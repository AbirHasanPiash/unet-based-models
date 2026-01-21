$models = @(
    "U_Net",
    "R2U_Net",
    "AttU_Net",
    "R2AttU_Net"
)

foreach ($model in $models) {
    Write-Host "=============================="
    Write-Host "Training model: $model"
    Write-Host "=============================="

    if ($model -like "*R2*") {
        python main.py `
          --mode train `
          --model_type $model `
          --cuda_idx 0 `
          --batch_size 4 `
          --num_workers 4 `
          --t 3
    }
    else {
        python main.py `
          --mode train `
          --model_type $model `
          --cuda_idx 0 `
          --batch_size 4 `
          --num_workers 4
    }
}
