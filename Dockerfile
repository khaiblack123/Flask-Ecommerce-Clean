FROM python:3.8-slim
##Dòng này chọn image cơ sở là python:3.8-slim, một phiên bản gọn nhẹ của Python 3.8. 
##Điều này giúp giảm kích thước image Docker cuối cùng.

WORKDIR /app
#Thiết lập thư mục làm việc bên trong container là /app. Các lệnh tiếp theo sẽ được thực hiện trong thư mục này.

COPY . /app
#Copy toàn bộ nội dung của thư mục hiện tại (có Dockerfile) vào thư mục /app trong container.

RUN pip install --no-cache-dir -r requirements.txt
#Cài đặt các thư viện yêu cầu trong file requirements.txt bằng pip.
#--no-cache-dir giúp giảm dung lượng image bằng cách không lưu bộ nhớ cache cài đặt.
EXPOSE 80
#Cho phép Docker mở cổng 80. 

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "main:app"]
#Lệnh thực thi khi container khởi động. Ở đây, gunicorn được sử dụng để chạy ứng dụng Flask.
#--bind "0.0.0.0:5000" chỉ định ứng dụng sẽ chạy trên cổng 5000, lắng nghe mọi địa chỉ IP.
#main:app ám chỉ module main.py chứa ứng dụng Flask với biến app.