<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <!-- Vẫn giữ liên kết tới main.css cho các style cơ bản -->
    <link rel="stylesheet" href="main.css" type="text/css"/>

    <!-- Thêm CSS riêng để định dạng các dòng kết quả dạng lưới (Grid/Flex) -->
    <style>
        .result-row {
            display: flex;
            margin-bottom: 12px;
            font-size: 15px;
            align-items: baseline;
        }
        .result-row label {
            flex: 0 0 160px; /* Giữ độ rộng nhãn cố định để thẳng hàng */
            font-weight: bold;
            color: var(--primary-teal, #007c8a);
        }
        .result-row span {
            flex: 1;
            color: #333;
        }
        .announcement-list {
            margin: 0;
            padding-left: 20px;
        }
    </style>
</head>

<body>
    <main class="survey-container">
        <h1>Thanks for joining our email list</h1>
        <p class="intro-text">Here is the information that you entered:</p>

        <!-- Sử dụng cấu trúc thẻ div .result-row để nhóm và căn lề -->
        <div class="result-row">
            <label>First Name:</label>
            <span>${user.firstName}</span>
        </div>

        <div class="result-row">
            <label>Last Name:</label>
            <span>${user.lastName}</span>
        </div>

        <div class="result-row">
            <label>Email:</label>
            <span>${user.email}</span>
        </div>

        <div class="result-row">
            <label>Date of Birth:</label>
            <span>${user.dob}</span>
        </div>

        <div class="result-row">
            <label>Heard about us from:</label>
            <span>
                <%
                    // Lấy đối tượng user để xử lý logic hiển thị
                    com.example.laptrinhweb.demo.User u = (com.example.laptrinhweb.demo.User) request.getAttribute("user");
                    if (u != null && u.getHearAbout() != null) {
                        String hear = u.getHearAbout();
                        // Dịch giá trị (value) sang chuỗi hiển thị
                        if(hear.equals("search")) out.print("Search engine");
                        else if(hear.equals("word")) out.print("Word of mouth");
                        else if(hear.equals("social")) out.print("Social Media");
                        else if(hear.equals("other")) out.print("Other");
                        else out.print(hear);
                    }
                %>
            </span>
        </div>

        <div class="result-row">
            <label>Contact me by:</label>
            <span>
                <%
                    if (u != null && u.getContactBy() != null) {
                        String contact = u.getContactBy();
                        // Dịch giá trị (value) sang chuỗi hiển thị
                        if(contact.equals("email_or_postal")) out.print("Email or postal mail");
                        else if(contact.equals("email")) out.print("Email");
                        else if(contact.equals("postal")) out.print("Postal mail");
                        else out.print(contact);
                    }
                %>
            </span>
        </div>

        <div class="result-row">
            <label>Announcements:</label>
            <span>
                <%
                    if (u != null && u.getAnnouncements() != null && u.getAnnouncements().length > 0) {
                        out.print("<ul class=\"announcement-list\">");
                        for (String item : u.getAnnouncements()) {
                            String displayItem = item;
                            // Dịch giá trị (value) của checkbox
                            if ("like".equals(item)) {
                                displayItem = "YES, I'd like that.";
                            } else if ("email_announcements".equals(item)) {
                                displayItem = "YES, please send me email announcements.";
                            }
                            out.print("<li>" + displayItem + "</li>");
                        }
                        out.print("</ul>");
                    } else {
                        out.print("None");
                    }
                %>
            </span>
        </div>

        <br>
        <!-- Đã thay đổi phần này: Dùng Javascript chuyển hướng trang thay vì dùng form -->
        <button type="button" class="submit-btn" onclick="window.location.href='/';">Return to Survey</button>
    </main>
</body>
</html>