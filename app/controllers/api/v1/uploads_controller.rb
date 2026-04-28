class Api::V1::UploadsController < ApplicationController
  def create
    file = params[:file]
    key = key = "uploads/#{SecureRandom.uuid}/#{file.original_filename}"

    S3Service.new.upload(file, key)

    upload = Upload.create!(
      filename: file.original_filename,
      s3_key: key,
      file_size: file.size,
      content_type: file.content_type
    )

    render json: { id: upload.id, filename: upload.filename, message: "File created successfully" }, status: :created
  end

  def show
    upload = Upload.find(params[:id])
    url = S3Service.new.download_url(upload.s3_key)
    render json: { download_url: url, expires_in: "5 mins" }, status: :ok
  end

  def destroy
    upload = Upload.find(params[:id])
    S3Service.new.delete(upload.s3_key)
    upload.destroy!
    render json: { message: "Deleted" }, status: :ok
  end
end
