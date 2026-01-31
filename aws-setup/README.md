# AWS S3 Upload Setup for Spectacles

## What This Does

**Spectacles → AWS S3 → Gemini API**

Videos captured on Spectacles upload DIRECTLY to AWS S3 using Fetch API (no laptop needed!).

## Quick Setup (15 minutes)

### Step 1: Create S3 Bucket

```bash
# Create bucket
aws s3 mb s3://spectacles-moments-YOUR-NAME

# Enable CORS
aws s3api put-bucket-cors --bucket spectacles-moments-YOUR-NAME --cors-configuration file://s3-cors.json
```

Create `s3-cors.json`:
```json
{
  "CORSRules": [
    {
      "AllowedOrigins": ["*"],
      "AllowedMethods": ["GET", "PUT", "POST"],
      "AllowedHeaders": ["*"],
      "MaxAgeSeconds": 3000
    }
  ]
}
```

### Step 2: Deploy Lambda Function

```bash
# Create deployment package
cd aws-setup
npm install aws-sdk
zip -r function.zip lambda-presigned-url.js node_modules/

# Create Lambda function
aws lambda create-function \
  --function-name spectacles-presigned-url \
  --runtime nodejs18.x \
  --role arn:aws:iam::YOUR-ACCOUNT:role/lambda-s3-role \
  --handler lambda-presigned-url.handler \
  --zip-file fileb://function.zip \
  --environment Variables="{S3_BUCKET=spectacles-moments-YOUR-NAME,S3_REGION=us-east-1}"
```

### Step 3: Create API Gateway

```bash
# Create API
aws apigatewayv2 create-api \
  --name spectacles-upload-api \
  --protocol-type HTTP \
  --target arn:aws:lambda:us-east-1:YOUR-ACCOUNT:function:spectacles-presigned-url

# Get API endpoint
aws apigatewayv2 get-apis
```

You'll get something like: `https://abc123.execute-api.us-east-1.amazonaws.com`

### Step 4: Configure Spectacles Lens

Edit `Assets/Scripts/CloudUpload.js`:

```javascript
var S3_PRESIGNED_URL_ENDPOINT = "https://YOUR-API-ID.execute-api.us-east-1.amazonaws.com";
var S3_BUCKET = "spectacles-moments-YOUR-NAME";
var S3_REGION = "us-east-1";
```

### Step 5: Test!

1. Say "GO" on Spectacles
2. Captures 60 seconds
3. Uploads to S3 automatically
4. Check S3 bucket:

```bash
aws s3 ls s3://spectacles-moments-YOUR-NAME/spectacles-moments/
```

You should see: `moment_1234567890.json`

## Full Workflow

```
1. Spectacles captures moment (374 frames)
   ↓
2. CloudUpload.js calls Lambda API
   ↓
3. Lambda generates presigned S3 URL
   ↓
4. Spectacles uploads directly to S3
   ↓
5. Video in S3 bucket
   ↓
6. Trigger Gemini processing (optional)
```

## Optional: Auto-Process with Gemini

Add S3 trigger to Lambda:

```javascript
// Auto-process Lambda (triggered by S3 upload)
const { GoogleGenerativeAI } = require("@google/generative-ai");

exports.handler = async (event) => {
    const bucket = event.Records[0].s3.bucket.name;
    const key = event.Records[0].s3.object.key;

    console.log(`New upload: s3://${bucket}/${key}`);

    // Download from S3
    const data = await s3.getObject({ Bucket: bucket, Key: key }).promise();
    const momentData = JSON.parse(data.Body.toString());

    // Process with Gemini
    const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
    const model = genAI.getGenerativeModel({ model: "gemini-2.0-flash-exp" });

    const result = await model.generateContent([
        "Analyze this sports moment and identify key highlights:",
        JSON.stringify(momentData)
    ]);

    console.log('Gemini analysis:', result.response.text());

    // Save analysis back to S3
    await s3.putObject({
        Bucket: bucket,
        Key: key.replace('.json', '_analysis.txt'),
        Body: result.response.text()
    }).promise();

    return { statusCode: 200, body: 'Processed' };
};
```

## Costs

**Very cheap for personal use:**

- S3 Storage: $0.023/GB/month
- S3 PUT requests: $0.005 per 1000 requests
- Lambda: Free tier covers 1M requests/month
- API Gateway: Free tier covers 1M requests/month

**Example**: 100 videos/month (5GB total) = ~$0.15/month

## Troubleshooting

**Error: "CORS policy blocked"**
- Check S3 CORS configuration
- Make sure `AllowedOrigins` includes `*` or your domain

**Error: "SignatureDoesNotMatch"**
- Check S3_BUCKET and S3_REGION are correct
- Verify Lambda has S3 permissions

**Error: "Presigned URL expired"**
- URL expires in 5 minutes
- Increase `Expires` in Lambda if needed

**Upload not working on Spectacles**
- Make sure using Fetch API (not RemoteServiceHttpRequest)
- Check console logs in Lens Studio
- Test with webhook.site first to verify Fetch works

## Testing Without AWS

Use webhook.site temporarily:

```javascript
// In CloudUpload.js, change uploadMoment to use simple endpoint:
function uploadMoment(momentData, onSuccess, onError) {
    uploadMetadataSimple(
        momentData,
        "https://webhook.site/YOUR-UNIQUE-ID",
        onSuccess,
        onError
    );
}
```

This confirms Fetch API is working before setting up AWS.

## Security

**Presigned URLs** are secure because:
- Temporary (expire in 5 minutes)
- Signed with AWS credentials (can't be forged)
- Only allow PUT to specific file
- No AWS credentials exposed in Spectacles code

## Next Steps

After S3 upload works:
1. Set up Gemini auto-processing
2. Create mobile app to view/share moments
3. Add real-time notifications
4. Build highlight reel generator
