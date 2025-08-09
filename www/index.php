<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LAMP Server - Trang Chủ</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            padding: 40px;
            max-width: 800px;
            width: 90%;
            text-align: center;
        }
        
        .logo {
            font-size: 3em;
            font-weight: bold;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 20px;
        }
        
        .subtitle {
            color: #666;
            font-size: 1.2em;
            margin-bottom: 30px;
        }
        
        .status-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin: 30px 0;
        }
        
        .status-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 20px;
            border-left: 5px solid #667eea;
        }
        
        .status-card h3 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .status-ok {
            color: #28a745;
            font-weight: bold;
        }
        
        .status-error {
            color: #dc3545;
            font-weight: bold;
        }
        
        .links {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-top: 30px;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 24px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            transition: transform 0.3s ease;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .info-section {
            margin-top: 30px;
            text-align: left;
            background: #f8f9fa;
            padding: 20px;
            border-radius: 15px;
        }
        
        .timestamp {
            color: #666;
            font-size: 0.9em;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">🚀 LAMP Server</div>
        <div class="subtitle">Linux + Apache + MySQL + PHP</div>
        
        <div class="status-grid">
            <div class="status-card">
                <h3>🌐 Apache</h3>
                <div class="status-ok">✅ Đang hoạt động</div>
                <small>Version: <?php echo apache_get_version(); ?></small>
            </div>
            
            <div class="status-card">
                <h3>🐘 PHP</h3>
                <div class="status-ok">✅ Đang hoạt động</div>
                <small>Version: <?php echo PHP_VERSION; ?></small>
            </div>
            
            <div class="status-card">
                <h3>🗄️ MySQL</h3>
                <?php
                try {
                    $pdo = new PDO('mysql:host=localhost;dbname=lamp_db', 'lamp_user', 'lamp123');
                    echo '<div class="status-ok">✅ Kết nối thành công</div>';
                    $version = $pdo->query('SELECT VERSION()')->fetchColumn();
                    echo '<small>Version: ' . $version . '</small>';
                } catch(PDOException $e) {
                    echo '<div class="status-error">❌ Lỗi kết nối</div>';
                    echo '<small>Error: ' . $e->getMessage() . '</small>';
                }
                ?>
            </div>
            
            <div class="status-card">
                <h3>💾 Hệ thống</h3>
                <div class="status-ok">✅ Ubuntu Linux</div>
                <small>Uptime: <?php echo shell_exec('uptime -p'); ?></small>
            </div>
        </div>
        
        <div class="links">
            <a href="info.php" class="btn">📊 PHP Info</a>
            <a href="phpmyadmin" class="btn">🗄️ phpMyAdmin</a>
            <a href="demo.php" class="btn">🎯 Demo Database</a>
        </div>
        
        <div class="info-section">
            <h3>📋 Thông tin Server</h3>
            <ul>
                <li><strong>Server Name:</strong> <?php echo $_SERVER['SERVER_NAME']; ?></li>
                <li><strong>Document Root:</strong> <?php echo $_SERVER['DOCUMENT_ROOT']; ?></li>
                <li><strong>Server Software:</strong> <?php echo $_SERVER['SERVER_SOFTWARE']; ?></li>
                <li><strong>PHP SAPI:</strong> <?php echo php_sapi_name(); ?></li>
                <li><strong>Memory Limit:</strong> <?php echo ini_get('memory_limit'); ?></li>
                <li><strong>Max Execution Time:</strong> <?php echo ini_get('max_execution_time'); ?>s</li>
            </ul>
        </div>
        
        <div class="timestamp">
            🕒 Trang được tải lúc: <?php echo date('d/m/Y H:i:s'); ?>
        </div>
    </div>
</body>
</html>