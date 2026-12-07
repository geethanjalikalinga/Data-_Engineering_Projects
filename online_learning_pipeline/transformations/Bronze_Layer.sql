CREATE OR REFRESH STREAMING TABLE bronze_course_enrollments_sdp AS
SELECT *,
       _metadata.file_name AS source_file,
       current_timestamp() AS loaded_at
FROM STREAM read_files('/Volumes/online/learning/platform/',
                       format => 'csv', header => true);
