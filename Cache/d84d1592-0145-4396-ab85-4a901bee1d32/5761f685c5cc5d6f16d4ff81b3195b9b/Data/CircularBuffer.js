/**
 * Circular Buffer Module
 * Efficiently stores video frames in a ring buffer
 * Handles memory-optimized frame storage for moment capture
 */

var CircularBuffer = {};

/**
 * Creates a new circular buffer for frame storage
 * @param {number} capacity - Maximum number of frames to store
 */
function CircularBuffer_Create(capacity) {
    return {
        frames: [],
        capacity: capacity,
        writeIndex: 0,
        readIndex: 0,
        count: 0,
        startTime: 0,
        endTime: 0,
        isFull: false,
        
        // Add a frame to the buffer
        add: function(frame) {
            if (this.count === 0) {
                this.startTime = frame.timestamp;
            }
            
            if (this.count < this.capacity) {
                this.frames.push(frame);
                this.count++;
            } else {
                // Overwrite oldest frame
                this.frames[this.writeIndex] = frame;
                this.isFull = true;
            }
            
            this.writeIndex = (this.writeIndex + 1) % this.capacity;
            this.endTime = frame.timestamp;
        },
        
        // Get all frames in chronological order
        getAllFrames: function() {
            if (!this.isFull) {
                return this.frames.slice(0, this.count);
            }
            
            // Buffer is full, reconstruct in order
            var ordered = [];
            for (var i = 0; i < this.capacity; i++) {
                var idx = (this.writeIndex + i) % this.capacity;
                ordered.push(this.frames[idx]);
            }
            return ordered;
        },
        
        // Get frames in a time range
        getFramesInRange: function(startTime, endTime) {
            var frames = this.getAllFrames();
            return frames.filter(function(f) {
                return f.timestamp >= startTime && f.timestamp <= endTime;
            });
        },
        
        // Clear the buffer
        clear: function() {
            this.frames = [];
            this.writeIndex = 0;
            this.readIndex = 0;
            this.count = 0;
            this.isFull = false;
            this.startTime = 0;
            this.endTime = 0;
        },
        
        // Get buffer statistics
        getStats: function() {
            return {
                capacity: this.capacity,
                count: this.count,
                isFull: this.isFull,
                utilization: (this.count / this.capacity * 100).toFixed(2) + "%",
                duration: (this.endTime - this.startTime).toFixed(3) + "s"
            };
        }
    };
}

CircularBuffer.create = CircularBuffer_Create;

module.exports = CircularBuffer;
