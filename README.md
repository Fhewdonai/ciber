<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bright & Playful Message Board</title>
    <!-- โหลดฟอนต์สไตล์เรียบง่ายและดูเป็นมิตร -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kanit:wght@300;400;500&display=swap" rel="stylesheet">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Kanit', sans-serif;
        }

        body {
            /* ปรับพื้นหลังเป็นสีฟ้าอ่อนพาสเทล สดใสขึ้น */
            background-color: #E0F7FA;
            color: #444;
            line-height: 1.6;
            padding: 0 20px;
        }

        .container {
            max-width: 600px;
            margin: 0 auto;
            min-height: 100vh;
            padding: 60px 0;
        }

        header {
            margin-bottom: 40px;
            text-align: center;
        }

        h1 {
            font-size: 2.2rem;
            font-weight: 500;
            /* สีชมพูเข้ม สดใสปนหวาน */
            color: #EC407A;
            letter-spacing: -0.5px;
            margin-bottom: 8px;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
        }

        p.subtitle {
            color: #777;
            font-size: 1rem;
            font-weight: 300;
        }

        /* ฟอร์มกรอกข้อความ */
        form {
            display: flex;
            flex-direction: column;
            gap: 18px;
            margin-bottom: 50px;
            background-color: #fff;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }

        input[type="text"], textarea {
            width: 100%;
            padding: 15px 20px;
            background-color: #F8F9FA;
            border: 2px solid #E1E8ED;
            border-radius: 10px;
            font-size: 1rem;
            color: #333;
            outline: none;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        /* เมื่อกดเลือกช่องกรอก ให้ขึ้นขอบสีฟ้า */
        input[type="text"]:focus, textarea:focus {
            border-color: #4DD0E1;
            box-shadow: 0 0 8px rgba(77, 208, 225, 0.4);
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        /* ปุ่มส่งข้อความ สีเหลืองส้ม สดใสสะดุดตา */
        button {
            padding: 15px;
            background-color: #FFB300;
            color: #fff;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.2s ease, transform 0.1s ease;
            box-shadow: 0 3px 6px rgba(255, 179, 0, 0.3);
        }

        button:hover {
            background-color: #FFA000;
        }

        button:active {
            transform: translateY(1px);
        }

        /* รายการข้อความ */
        .messages-title {
            font-size: 1.2rem;
            font-weight: 500;
            color: #333;
            margin-bottom: 25px;
            padding-bottom: 10px;
            text-align: center;
        }

        .message-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        /* การ์ดข้อความแต่ละอัน */
        .message-card {
            background-color: #fff;
            border-left: 5px solid #EC407A; /* เพิ่มแถบสีชมพูด้านซ้าย */
            border-radius: 12px;
            padding: 22px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
            transition: transform 0.2s ease;
        }

        .message-card:hover {
            transform: scale(1.02);
        }

        .message-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
            border-bottom: 1px solid #F1F1F1;
            padding-bottom: 8px;
        }

        .author {
            font-weight: 500;
            /* สีฟ้าเข้ม ให้ความรู้สึกเชื่อถือ */
            color: #00838F;
            font-size: 1rem;
        }

        .date {
            font-size: 0.85rem;
            color: #999;
            font-weight: 300;
        }

        .message-text {
            color: #555;
            font-weight: 300;
            white-space: pre-line;
            font-size: 1rem;
            line-height: 1.7;
        }

        .empty-state {
            text-align: center;
            color: #AAA;
            font-weight: 300;
            padding: 40px 0;
            font-size: 1.1rem;
        }
    </style>
</head>
<body>

    <div class="container">
        <header>
            <h1>🌟 กล่องฝากข้อความ 🌟</h1>
            <p class="subtitle">พิมพ์ข้อความสนุกๆ หรือสิ่งที่อยากบอกแล้วส่งมาได้เลย!</p>
        </header>

        <!-- ฟอร์มรับข้อความ -->
        <form id="messageForm">
            <input type="text" id="nameInput" placeholder="✨ ชื่อของคุณ (ไม่ระบุได้)" autocomplete="off">
            <textarea id="textInput" placeholder="✍️ พิมพ์ข้อความที่นี่..." required></textarea>
            <button type="submit">ส่งข้อความสดใส</button>
        </form>

        <!-- โซนแสดงข้อความ -->
        <div class="messages-title">🌈 ข้อความที่ส่งมาทั้งหมด</div>
        <div class="message-list" id="messageList">
            <!-- ข้อความจะมาแสดงตรงนี้ด้วย JavaScript -->
        </div>
    </div>

    <script>
        const messageForm = document.getElementById('messageForm');
        const nameInput = document.getElementById('nameInput');
        const textInput = document.getElementById('textInput');
        const messageList = document.getElementById('messageList');

        // โหลดข้อความเก่าจาก LocalStorage
        let messages = JSON.parse(localStorage.getItem('bright_messages')) || [];

        // ฟังก์ชันแสดงผลข้อความ
        function renderMessages() {
            messageList.innerHTML = '';

            if (messages.length === 0) {
                messageList.innerHTML = '<div class="empty-state">🎉 ยังไม่มีข้อความ ยประเดิมคนแรกได้เลย! 🎉</div>';
                return;
            }

            messages.forEach((msg) => {
                const card = document.createElement('div');
                card.className = 'message-card';
                card.innerHTML = `
                    <div class="message-header">
                        <span class="author">👤 ${escapeHtml(msg.name)}</span>
                        <span class="date">📅 ${msg.date}</span>
                    </div>
                    <div class="message-text">${escapeHtml(msg.text)}</div>
                `;
                messageList.appendChild(card);
            });
        }

        // ฟังก์ชันเมื่อกดส่งข้อความ
        messageForm.addEventListener('submit', (e) => {
            e.preventDefault();

            const newMsg = {
                id: Date.now(),
                name: nameInput.value.trim() || 'ผู้ไม่ประสงค์ออกนาม ✨',
                text: textInput.value.trim(),
                // ปรับรูปแบบเวลาให้ดูเป็นมิตรขึ้น
                date: new Date().toLocaleTimeString('th-TH', { hour: '2-digit', minute: '2-digit' }) + ' น.'
            };

            // เพิ่มข้อความใหม่ไว้หน้าสุด
            messages.unshift(newMsg);

            // บันทึกลงความจำเบราว์เซอร์
            localStorage.setItem('bright_messages', JSON.stringify(messages));

            // ล้างช่องกรอก
            nameInput.value = '';
            textInput.value = '';

            // แสดงผลใหม่
            renderMessages();
        });

        // ฟังก์ชันป้องกัน HTML Injection
        function escapeHtml(text) {
            return text.replace(/&/g, "&amp;")
                       .replace(/</g, "&lt;")
                       .replace(/>/g, "&gt;")
                       .replace(/"/g, "&quot;")
                       .replace(/'/g, "&#039;");
        }

        // แสดงผลครั้งแรกตอนเปิดหน้าเว็บ
        renderMessages();
    </script>
</body>
</html>
