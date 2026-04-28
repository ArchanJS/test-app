class S3Service
  def initialize
    @client = Aws::S3::Client.new
    @bucket = ENV["S3_BUCKET"]
  end

  def upload(file, key)
    @client.put_object(
      bucket: @bucket,
      key: key,
      body: file.read,
      content_type: file.content_type
    )
    key
  end

  def download_url(key, expires_in: 300)
    signer = Aws::S3::Presigner.new(client: @client)
    signer.presigned_url(:get_object, bucket: @bucket, key: key, expires_in: expires_in)
  end

  def delete(key)
    @client.delete_object(bucket: @bucket, key: key)
  end
end
