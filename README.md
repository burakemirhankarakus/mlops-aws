# MLOps on AWS with Terraform

Bu proje, **Terraform kullanarak AWS üzerinde uçtan uca MLOps pipeline
kurulumu** örneğini göstermektedir.

Pipeline, **data preprocessing → model training → evaluation →
deployment gate** adımlarını otomatikleştirmek için **AWS Lambda + Step
Functions + S3** servislerini kullanır.

------------------------------------------------------------------------

##  Mimarinin Özeti

-   **Terraform**: Altyapı kodu (IaC) ile kaynakların kurulumu
-   **AWS Lambda**: Preprocess, Train ve Evaluate adımlarının sunucusuz
    fonksiyonları
-   **AWS Step Functions**: Tüm pipeline akışının orkestrasyonu
-   **Amazon S3**: Artifact storage (dataset, modeller, metrikler)

**Pipeline Akışı:**

1.  **Preprocess**: Ham veriyi işler ve `data/` klasörüne yazar
2.  **Train**: Yeni model eğitir ve `models/` klasörüne kaydeder
3.  **Evaluate**: Modelin doğruluk (accuracy) skorunu hesaplar,
    `metrics/` klasörüne yazar
4.  **Gate**: Accuracy \>= 0.6 ise **Approved**, aksi halde **Rejected**

------------------------------------------------------------------------

##  Repository Yapısı

``` bash
mlops-aws/
├── infra/
│   └── terraform/        # Terraform kodları
│       ├── main.tf
│       ├── providers.tf
│       ├── lambdas.tf
│       ├── sfn.tf
│       └── outputs.tf
├── lambdas/              # Lambda fonksiyon kodları
│   ├── preprocess/
│   ├── train/
│   └── evaluate/
└── artifacts/            # Kanıt dosyaları (indirilen S3 json'lar)
    ├── features/
    ├── models/
    └── metrics/
```

------------------------------------------------------------------------

##  Kurulum

### 1. Repo'yu klonla

``` bash
git clone https://github.com/<username>/mlops-aws.git
cd mlops-aws/infra/terraform
```

### 2. Terraform init

``` bash
terraform init
```

### 3. Terraform apply

``` bash
terraform apply -auto-approve   -var="project=mlops-aws"   -var="aws_profile=<aws_profile>"   -var="region=eu-central-1"
```

------------------------------------------------------------------------

##  Örnek Çalışma Çıktıları

Pipeline çalıştırıldığında aşağıdaki artifact'ler üretildi ve S3'e
kaydedildi:

-   `data/processed.json` → İşlenmiş veri
-   `models/model-*.pkl` → Eğitilen model
-   `metrics/metrics.json` → Accuracy sonuçları

 Bu repo'da `artifacts/` klasöründe bu dosyaların bir kopyası **kanıt
olarak** yer almaktadır.

Örnek `metrics.json` çıktısı:

``` json
{
  "accuracy": 0.72,
  "threshold": 0.6,
  "status": "Approved"
}
```

------------------------------------------------------------------------

##  Kullanılan Teknolojiler

-   [Terraform](https://www.terraform.io/)
-   [AWS Lambda](https://aws.amazon.com/lambda/)
-   [AWS Step Functions](https://aws.amazon.com/step-functions/)
-   [Amazon S3](https://aws.amazon.com/s3/)


Bu Markdown Chatgpt ile oluşturulmuştur.