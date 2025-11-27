<?php
class AuthController {
    private PDO $db; private JwtHelper $jwt;
    public function __construct(PDO $db, JwtHelper $jwt) { $this->db = $db; $this->jwt = $jwt; }

    public function register() {
        try {
            $input = json_decode(file_get_contents('php://input'), true) ?? [];
            foreach (['name','email','password'] as $f) if (empty($input[$f])) return json_response(['message'=>"Thiếu trường $f"], 422);
            if (User::findByEmail($this->db, $input['email'])) return json_response(['message'=>'Email đã tồn tại'], 409);
            $id = User::create($this->db, $input);
            $token = $this->jwt->encode(['sub'=>$id, 'role'=>$input['role'] ?? 'candidate']);
            return json_response(['token'=>$token, 'user'=>User::findById($this->db, $id)]);
        } catch (Throwable $e) { return json_response(['message'=>'Lỗi đăng ký','error'=>$e->getMessage()],500); }
    }

    public function login() {
        try {
            $input = json_decode(file_get_contents('php://input'), true) ?? [];
            foreach (['email','password'] as $f) if (empty($input[$f])) return json_response(['message'=>"Thiếu trường $f"], 422);
            $u = User::findByEmail($this->db, $input['email']);
            if (!$u || !password_verify($input['password'], $u['password_hash'])) return json_response(['message'=>'Thông tin đăng nhập không đúng'], 401);
            $token = $this->jwt->encode(['sub'=>$u['id'], 'role'=>$u['role']]);
            return json_response(['token'=>$token, 'user'=>$u]);
        } catch (Throwable $e) { return json_response(['message'=>'Lỗi đăng nhập','error'=>$e->getMessage()],500); }
    }

    public function me() {
        $token = get_bearer_token();
        if (!$token) return json_response(['message'=>'Thiếu token'], 401);
        $payload = $this->jwt->decode($token);
        if (!$payload) return json_response(['message'=>'Token không hợp lệ'], 401);
        $u = User::findById($this->db, (int)$payload['sub']);
        if (!$u) return json_response(['message'=>'Không tìm thấy user'], 404);
        return json_response(['user'=>$u]);
    }
}

