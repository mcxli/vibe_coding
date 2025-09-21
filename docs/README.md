# Vibe Coding API ドキュメント

## 概要

このディレクトリには、Vibe Coding アプリケーションのAPI仕様書が含まれています。

## ファイル構成

- `api-spec.yaml` - OpenAPI 3.0形式のAPI仕様書
- `README.md` - このファイル

## API仕様書について

### 形式
- OpenAPI 3.0.3準拠
- YAML形式

### 含まれるAPI

#### Hello API
- `GET /api/v1/hello` - Hello APIエンドポイント
- `GET /api/v1/hello/index` - Hello APIインデックスエンドポイント
- `GET /` - ルートエンドポイント

#### Health API
- `GET /up` - ヘルスチェックエンドポイント

## 使用方法

### 1. Swagger UIでの表示

以下のオンラインツールでYAMLファイルを読み込んで表示できます：

- [Swagger Editor](https://editor.swagger.io/)
- [Swagger UI](https://petstore.swagger.io/)

### 2. ローカルでのSwagger UI起動

```bash
# Docker を使用する場合
docker run -p 8080:8080 -e SWAGGER_JSON=/api-spec.yaml -v $(pwd):/usr/share/nginx/html swaggerapi/swagger-ui

# Node.js を使用する場合
npx swagger-ui-serve docs/api-spec.yaml
```

### 3. コード生成

OpenAPI Generator を使用して、クライアントコードやサーバースケルトンを生成できます：

```bash
# JavaScript クライアント生成
openapi-generator-cli generate -i docs/api-spec.yaml -g javascript -o generated/js-client

# TypeScript クライアント生成  
openapi-generator-cli generate -i docs/api-spec.yaml -g typescript-axios -o generated/ts-client
```

## 開発環境での確認

```bash
# サーバー起動
bin/rails server

# API エンドポイントの確認
curl -X GET "http://localhost:3000/api/v1/hello" -H "accept: application/json"
curl -X GET "http://localhost:3000/up" -H "accept: text/plain"
```

## 更新について

API仕様書は、APIの変更に合わせて更新してください。

### 更新手順

1. APIエンドポイントの追加・変更・削除があった場合
2. `docs/api-spec.yaml` を編集
3. バージョン番号を更新（セマンティックバージョニング）
4. 変更内容をコミットしてプッシュ

## 注意事項

- この仕様書は現在のアプリケーションの状態を反映しています
- 将来のAPIの拡張に備えて、認証スキーム（ApiKeyAuth）を定義済みです
- 本番環境のサーバーURLは適切に変更してください 