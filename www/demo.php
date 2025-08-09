<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demo Database - LAMP Server</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            padding: 40px;
            max-width: 1000px;
            margin: 0 auto;
        }
        
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .logo {
            font-size: 2.5em;
            font-weight: bold;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }
        
        .form-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }
        
        input[type="text"], input[type="email"] {
            width: 100%;
            padding: 10px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
        }
        
        input[type="text"]:focus, input[type="email"]:focus {
            border-color: #667eea;
            outline: none;
        }
        
        .btn {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-size: 16px;
            transition: transform 0.3s ease;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .users-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        .users-table th, .users-table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        
        .users-table th {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
        }
        
        .users-table tr:hover {
            background: #f5f5f5;
        }
        
        .message {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #667eea;
            text-decoration: none;
        }
        
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="logo">🎯 Demo Database</div>
            <p>Minh họa kết nối và thao tác với MySQL Database</p>
        </div>
        
        <?php
        $message = '';
        $messageType = '';
        
        // Kết nối database
        try {
            $pdo = new PDO('mysql:host=localhost;dbname=lamp_db', 'lamp_user', 'lamp123');
            $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            
            // Tạo bảng users nếu chưa tồn tại
            $createTable = "
                CREATE TABLE IF NOT EXISTS users (
                    id INT AUTO_INCREMENT PRIMARY KEY,
                    name VARCHAR(100) NOT NULL,
                    email VARCHAR(100) NOT NULL UNIQUE,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
            ";
            $pdo->exec($createTable);
            
            // Xử lý form submit
            if ($_POST['action'] === 'add' && !empty($_POST['name']) && !empty($_POST['email'])) {
                $stmt = $pdo->prepare("INSERT INTO users (name, email) VALUES (?, ?)");
                if ($stmt->execute([$_POST['name'], $_POST['email']])) {
                    $message = "✅ Thêm người dùng thành công!";
                    $messageType = 'success';
                } else {
                    $message = "❌ Lỗi khi thêm người dùng!";
                    $messageType = 'error';
                }
            }
            
            // Xử lý xóa dữ liệu
            if ($_POST['action'] === 'clear') {
                $pdo->exec("DELETE FROM users");
                $message = "🗑️ Đã xóa tất cả dữ liệu!";
                $messageType = 'success';
            }
            
        } catch(PDOException $e) {
            $message = "❌ Lỗi kết nối database: " . $e->getMessage();
            $messageType = 'error';
        }
        ?>
        
        <?php if ($message): ?>
            <div class="message <?php echo $messageType; ?>">
                <?php echo $message; ?>
            </div>
        <?php endif; ?>
        
        <div class="form-section">
            <h3>➕ Thêm Người Dùng Mới</h3>
            <form method="POST">
                <input type="hidden" name="action" value="add">
                <div class="form-group">
                    <label for="name">Họ và Tên:</label>
                    <input type="text" id="name" name="name" required placeholder="Nhập họ và tên">
                </div>
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" required placeholder="Nhập địa chỉ email">
                </div>
                <button type="submit" class="btn">Thêm Người Dùng</button>
            </form>
        </div>
        
        <div class="form-section">
            <h3>👥 Danh Sách Người Dùng</h3>
            <?php
            if (isset($pdo)) {
                try {
                    $stmt = $pdo->query("SELECT * FROM users ORDER BY created_at DESC");
                    $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
                    
                    if (count($users) > 0) {
                        echo '<table class="users-table">';
                        echo '<thead><tr><th>ID</th><th>Họ và Tên</th><th>Email</th><th>Ngày Tạo</th></tr></thead>';
                        echo '<tbody>';
                        
                        foreach ($users as $user) {
                            echo '<tr>';
                            echo '<td>' . htmlspecialchars($user['id']) . '</td>';
                            echo '<td>' . htmlspecialchars($user['name']) . '</td>';
                            echo '<td>' . htmlspecialchars($user['email']) . '</td>';
                            echo '<td>' . date('d/m/Y H:i', strtotime($user['created_at'])) . '</td>';
                            echo '</tr>';
                        }
                        
                        echo '</tbody></table>';
                        
                        echo '<form method="POST" style="margin-top: 20px;">';
                        echo '<input type="hidden" name="action" value="clear">';
                        echo '<button type="submit" class="btn" onclick="return confirm(\'Bạn có chắc muốn xóa tất cả dữ liệu?\')" style="background: #dc3545;">🗑️ Xóa Tất Cả</button>';
                        echo '</form>';
                    } else {
                        echo '<p>📝 Chưa có người dùng nào. Hãy thêm người dùng đầu tiên!</p>';
                    }
                } catch(PDOException $e) {
                    echo '<p class="error">Lỗi khi lấy dữ liệu: ' . $e->getMessage() . '</p>';
                }
            }
            ?>
        </div>
        
        <div class="form-section">
            <h3>📊 Thông Tin Database</h3>
            <?php
            if (isset($pdo)) {
                try {
                    // Lấy thông tin database
                    $dbInfo = $pdo->query("SELECT DATABASE() as db_name")->fetch();
                    $tableInfo = $pdo->query("SHOW TABLE STATUS LIKE 'users'")->fetch();
                    $userCount = $pdo->query("SELECT COUNT(*) as count FROM users")->fetch();
                    
                    echo '<ul>';
                    echo '<li><strong>Database:</strong> ' . $dbInfo['db_name'] . '</li>';
                    echo '<li><strong>Bảng:</strong> users</li>';
                    echo '<li><strong>Số lượng bản ghi:</strong> ' . $userCount['count'] . '</li>';
                    if ($tableInfo) {
                        echo '<li><strong>Engine:</strong> ' . $tableInfo['Engine'] . '</li>';
                        echo '<li><strong>Collation:</strong> ' . $tableInfo['Collation'] . '</li>';
                    }
                    echo '</ul>';
                } catch(PDOException $e) {
                    echo '<p class="error">Lỗi khi lấy thông tin database: ' . $e->getMessage() . '</p>';
                }
            }
            ?>
        </div>
        
        <a href="index.php" class="back-link">← Quay lại trang chủ</a>
    </div>
</body>
</html>