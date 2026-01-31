/**
 * AWS Lambda Function: Generate S3 Presigned URLs
 *
 * Deploy this to AWS Lambda to generate presigned URLs for Spectacles uploads
 *
 * Setup:
 * 1. Create Lambda function in AWS
 * 2. Set environment variables: S3_BUCKET, S3_REGION
 * 3. Attach IAM role with S3 PutObject permission
 * 4. Create API Gateway trigger
 * 5. Use API Gateway URL in CloudUpload.js
 */

const AWS = require('aws-sdk');
const s3 = new AWS.S3();

exports.handler = async (event) => {
    console.log('Received request:', JSON.stringify(event));

    // Parse request body
    const body = JSON.parse(event.body || '{}');
    const filename = body.filename || `moment_${Date.now()}.json`;
    const contentType = body.contentType || 'application/json';

    const bucket = process.env.S3_BUCKET;
    const region = process.env.S3_REGION || 'us-east-1';

    // Generate presigned URL for PUT operation
    const params = {
        Bucket: bucket,
        Key: `spectacles-moments/${filename}`,
        ContentType: contentType,
        Expires: 300 // URL expires in 5 minutes
    };

    try {
        const presignedUrl = await s3.getSignedUrlPromise('putObject', params);

        console.log('Generated presigned URL for:', filename);

        return {
            statusCode: 200,
            headers: {
                'Access-Control-Allow-Origin': '*',
                'Access-Control-Allow-Headers': 'Content-Type',
                'Access-Control-Allow-Methods': 'POST, OPTIONS'
            },
            body: JSON.stringify({
                url: presignedUrl,
                filename: filename,
                bucket: bucket,
                key: `spectacles-moments/${filename}`
            })
        };
    } catch (error) {
        console.error('Error generating presigned URL:', error);

        return {
            statusCode: 500,
            headers: {
                'Access-Control-Allow-Origin': '*'
            },
            body: JSON.stringify({
                error: 'Failed to generate presigned URL',
                message: error.message
            })
        };
    }
};
