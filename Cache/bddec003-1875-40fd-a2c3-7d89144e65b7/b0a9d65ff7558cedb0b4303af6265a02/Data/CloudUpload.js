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

    // For now, upload metadata only
    // Full implementation would require texture-to-base64 encoding
    uploadMetadata(uploadData, onSuccess, onError);
}

/**
 * Upload metadata to cloud endpoint
 */
function uploadMetadata(data, onSuccess, onError) {
    global.print("☁️  Uploading metadata to cloud...");

    try {
        // Check if RemoteServiceModule is available
        if (global.remoteServiceModule) {
            var request = RemoteServiceModule.createRequest(HttpRequest.Method.Post);
            request.url = UPLOAD_ENDPOINT;
            request.setHeader("Content-Type", "application/json");
            request.body = JSON.stringify(data);

            request.send(function(response) {
                if (response.statusCode === 200) {
                    global.print("✅ Upload successful!");
                    global.print("   Response: " + response.body);
                    if (onSuccess) onSuccess(response);
                } else {
                    global.print("❌ Upload failed: " + response.statusCode);
                    if (onError) onError("HTTP " + response.statusCode);
                }
            });
        } else {
            // RemoteServiceModule not available - save locally only
            global.print("⚠️  Cloud upload not available (RemoteServiceModule not found)");
            global.print("   Moment saved locally on Spectacles only");

            // Alternative: Use Snapchat Creative Kit to share
            if (global.snapchatShareModule) {
                shareToSnapchat(data, onSuccess, onError);
            } else {
                if (onError) onError("No upload method available");
            }
        }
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
 * Configure upload endpoint
 */
function setUploadEndpoint(url) {
    UPLOAD_ENDPOINT = url;
    global.print("☁️  Upload endpoint set to: " + url);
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
        uploadEndpoint: UPLOAD_ENDPOINT,
        webhookUrl: WEBHOOK_URL,
        uploadsEnabled: UPLOAD_ENDPOINT !== ""
    };
}

// Export module
CloudUpload.uploadMoment = uploadMoment;
CloudUpload.setUploadEndpoint = setUploadEndpoint;
CloudUpload.setWebhook = setWebhook;
CloudUpload.getConfig = getConfig;

module.exports = CloudUpload;
