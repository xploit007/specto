/**
 * Cloud Upload Module
 * Uploads captured moments to AWS S3 using Fetch API
 *
 * IMPORTANT: Uses Fetch API which WORKS on Spectacles!
 * (RemoteServiceHttpRequest PUT doesn't work on Spectacles)
 */

var CloudUpload = {};

// AWS S3 Configuration
var S3_PRESIGNED_URL_ENDPOINT = "https://your-api.com/get-presigned-url";  // Your API that generates S3 presigned URLs
var S3_BUCKET = "your-bucket-name";
var S3_REGION = "us-east-1";
var WEBHOOK_URL = "";  // Optional webhook

/**
 * Upload moment data to cloud storage
 * @param {Object} momentData - The captured moment with frames
 * @param {Function} onSuccess - Callback on successful upload
 * @param {Function} onError - Callback on error
 */
function uploadMoment(momentData, onSuccess, onError) {
    if (!momentData) {
        global.print("❌ No moment data to upload");
        if (onError) onError("No moment data");
        return;
    }

    global.print("☁️  Starting cloud upload...");
    global.print("   Frames: " + momentData.frameCount);
    global.print("   Duration: " + momentData.duration + "s");

    // Prepare upload data
    var uploadData = {
        timestamp: momentData.timestamp,
        duration: momentData.duration,
        frameCount: momentData.frameCount,
        metadata: momentData.metadata,
        frames: []
    };

    // Convert frames to base64 (for upload)
    // Note: This is a simplified version - actual implementation would need
    // to encode textures to base64 or upload as multipart form data
    global.print("   Preparing " + momentData.frames.length + " frames for upload...");

    // Upload to S3 using Fetch API
    uploadToS3(uploadData, onSuccess, onError);
}

/**
 * Upload to AWS S3 using Fetch API (WORKS ON SPECTACLES!)
 */
function uploadToS3(data, onSuccess, onError) {
    global.print("☁️  Uploading to AWS S3 using Fetch API...");

    try {
        var filename = "moment_" + data.timestamp + ".json";

        // Step 1: Get presigned URL from your API
        global.print("📋 Getting S3 presigned URL...");

        fetch(S3_PRESIGNED_URL_ENDPOINT, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                filename: filename,
                contentType: 'application/json'
            })
        })
        .then(function(response) {
            return response.json();
        })
        .then(function(result) {
            var presignedUrl = result.url;
            global.print("✅ Got presigned URL");

            // Step 2: Upload to S3 using presigned URL
            global.print("📤 Uploading to S3...");

            return fetch(presignedUrl, {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(data)
            });
        })
        .then(function(uploadResponse) {
            if (uploadResponse.status === 200) {
                global.print("✅ Successfully uploaded to S3!");
                global.print("   File: " + filename);
                global.print("   Bucket: " + S3_BUCKET);

                if (onSuccess) {
                    onSuccess({
                        success: true,
                        filename: filename,
                        bucket: S3_BUCKET
                    });
                }
            } else {
                global.print("❌ S3 upload failed: " + uploadResponse.status);
                if (onError) onError("S3 upload failed: " + uploadResponse.status);
            }
        })
        .catch(function(error) {
            global.print("❌ Upload error: " + error);
            if (onError) onError(error.toString());
        });

    } catch (e) {
        global.print("❌ Upload exception: " + e);
        if (onError) onError(e.toString());
    }
}

/**
 * Alternative: Direct upload with metadata only (simpler, works immediately)
 */
function uploadMetadataSimple(data, endpoint, onSuccess, onError) {
    global.print("☁️  Uploading metadata using Fetch API...");

    try {
        fetch(endpoint, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(data)
        })
        .then(function(response) {
            return response.text();
        })
        .then(function(responseText) {
            global.print("✅ Upload successful!");
            global.print("   Response: " + responseText);
            if (onSuccess) onSuccess({ response: responseText });
        })
        .catch(function(error) {
            global.print("❌ Upload failed: " + error);
            if (onError) onError(error.toString());
        });

    } catch (e) {
        global.print("❌ Upload error: " + e);
        if (onError) onError(e.toString());
    }
}

/**
 * Share moment to Snapchat (alternative to cloud upload)
 */
function shareToSnapchat(momentData, onSuccess, onError) {
    global.print("📤 Sharing to Snapchat...");

    // This would use Snapchat Creative Kit or Lens Studio sharing APIs
    // Implementation depends on Spectacles SDK version
    global.print("⚠️  Snapchat sharing requires manual export from Spectacles app");
    global.print("   Go to Spectacles app → Memories → Export saved moment");

    if (onSuccess) onSuccess({ method: "manual_export" });
}

/**
 * Configure S3 settings
 */
function configureS3(bucket, region, presignedEndpoint) {
    S3_BUCKET = bucket;
    S3_REGION = region;
    S3_PRESIGNED_URL_ENDPOINT = presignedEndpoint;
    global.print("☁️  S3 configured:");
    global.print("   Bucket: " + bucket);
    global.print("   Region: " + region);
    global.print("   Presigned URL endpoint: " + presignedEndpoint);
}

/**
 * Configure webhook URL for notifications
 */
function setWebhook(url) {
    WEBHOOK_URL = url;
    global.print("🔔 Webhook set to: " + url);
}

/**
 * Get current configuration
 */
function getConfig() {
    return {
        s3Endpoint: S3_PRESIGNED_URL_ENDPOINT,
        s3Bucket: S3_BUCKET,
        s3Region: S3_REGION,
        webhookUrl: WEBHOOK_URL,
        uploadsEnabled: S3_PRESIGNED_URL_ENDPOINT !== ""
    };
}

// Export module
CloudUpload.uploadMoment = uploadMoment;
CloudUpload.uploadToS3 = uploadToS3;
CloudUpload.uploadMetadataSimple = uploadMetadataSimple;
CloudUpload.configureS3 = configureS3;
CloudUpload.setWebhook = setWebhook;
CloudUpload.getConfig = getConfig;

module.exports = CloudUpload;
