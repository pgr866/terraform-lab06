# 🚀 Pasos

1. **🔑 Copiar clave JSON**
   Coloca la clave JSON de la Cuenta de servicio de Google Cloud (`gcp-identity.json`) en la raíz del proyecto.

2. **⚙️ Configurar variables**
   Ajusta los archivos de variables según corresponda:
   - `modules/Google-Storage/variables.tf`
   - `modules/OpenStack/variables.tf`

3. **🛠 Inicializar Terraform**
   ```bash
   terraform init
   ```

4. **✅ Aplicar cambios con Terraform**
   ```bash
   terraform apply
   ```
