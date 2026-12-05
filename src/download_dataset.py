
import kagglehub
import os

# Step 1: Download dataset
print("Downloading LendingClub dataset...")

path = kagglehub.dataset_download(
    "wordsforthewise/lending-club"
)

# Step 2: Display dataset location
print("\nDataset downloaded successfully!")
print("Dataset location:", path)

# Step 3: List available files
print("\nFiles in dataset:")

for root, dirs, files in os.walk(path):
    for file in files:
        file_path = os.path.join(root, file)
        size_mb = os.path.getsize(file_path) / (1024 * 1024)

        print(f"{file} - {size_mb:.2f} MB")
        
print("\nDownload completed!")
