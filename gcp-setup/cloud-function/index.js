/**
 * GCP Cloud Function: Auto-process Spectacles videos with Gemini API
 *
 * Triggered when video uploaded to GCS bucket
 * Analyzes with Gemini 2.0 Flash and saves results
 */

const { GoogleGenerativeAI } = require("@google/generative-ai");
const { Storage } = require("@google-cloud/storage");
const storage = new Storage();

exports.processSpectaclesVideo = async (event, context) => {
    const file = event;
    const bucket = file.bucket;
    const filename = file.name;

    console.log(`📹 New video uploaded: gs://${bucket}/${filename}`);

    // Skip non-video files
    if (!filename.endsWith('.mp4') && !filename.endsWith('.mov')) {
        console.log('⏭️  Skipping non-video file');
        return;
    }

    // Skip analysis files
    if (filename.includes('_analysis')) {
        console.log('⏭️  Skipping analysis file');
        return;
    }

    try {
        // Initialize Gemini
        const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
        const model = genAI.getGenerativeModel({ model: "gemini-2.0-flash-exp" });

        // Get video from GCS
        const videoFile = storage.bucket(bucket).file(filename);
        const [videoBuffer] = await videoFile.download();

        console.log(`📥 Downloaded video: ${videoBuffer.length} bytes`);

        // Upload to Gemini File API
        const uploadResult = await model.uploadFile({
            fileData: videoBuffer,
            mimeType: "video/mp4"
        });

        console.log(`✅ Uploaded to Gemini File API: ${uploadResult.file.uri}`);

        // Analyze with Gemini
        const prompt = `Analyze this sports moment captured from Snap Spectacles:

1. **Sport**: What sport is this?
2. **Key Action**: What's happening? (e.g., "3-point shot", "touchdown", "goal")
3. **Best Moment**: At what timestamp is the most exciting moment?
4. **Highlight Clip**: Suggest start/end timestamps for a 30-second highlight
5. **Quality Issues**: Any problems? (blur, lighting, shaky, etc.)
6. **Social Media Caption**: Write an Instagram/TikTok caption (max 100 chars)
7. **Hashtags**: Suggest 5 relevant hashtags

Format your response as clean, parseable JSON.`;

        const result = await model.generateContent([
            {
                fileData: {
                    mimeType: uploadResult.file.mimeType,
                    fileUri: uploadResult.file.uri
                }
            },
            { text: prompt }
        ]);

        const analysis = result.response.text();
        console.log("🤖 Gemini analysis complete");
        console.log(analysis);

        // Save analysis to GCS
        const analysisFilename = filename.replace(/\.(mp4|mov)$/, '_analysis.json');
        const analysisFile = storage.bucket(bucket).file(analysisFilename);

        await analysisFile.save(JSON.stringify({
            video: filename,
            timestamp: new Date().toISOString(),
            gemini_model: "gemini-2.0-flash-exp",
            analysis: analysis,
            video_url: `https://storage.googleapis.com/${bucket}/${filename}`
        }, null, 2));

        console.log(`💾 Analysis saved: gs://${bucket}/${analysisFilename}`);

        return {
            success: true,
            video: filename,
            analysis: analysisFilename,
            video_url: `https://storage.googleapis.com/${bucket}/${filename}`,
            analysis_url: `https://storage.googleapis.com/${bucket}/${analysisFilename}`
        };

    } catch (error) {
        console.error("❌ Error processing video:", error);
        throw error;
    }
};
