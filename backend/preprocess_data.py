import tensorflow_datasets as tfds

# Load the shapes3d dataset with metadata
dataset, info = tfds.load("shapes3d", with_info=True)

# Print dataset info for a quick overview
print("Dataset Info:", info)

# Inspect a single example to understand the keys
for example in dataset['train'].take(1):  # Take a single example from the train split
    print("Example structure:", example)  # Print the structure of the example

# Preprocess the dataset by extracting image and label
def preprocess_data(dataset):
    processed_data = []
    
    # Iterate through the dataset
    for example in dataset:
        # Extract image
        image = example['image']
        
        # Extract multiple labels (based on the example structure above)
        label = {
            'floor_hue': example['label_floor_hue'],
            'object_hue': example['label_object_hue'],
            'orientation': example['label_orientation'],
            'scale': example['label_scale'],
            'shape': example['label_shape'],
            'wall_hue': example['label_wall_hue']
        }
        
        # Append the processed image and label to the list
        processed_data.append((image, label))
    
    return processed_data

# Process the training data
processed_data = preprocess_data(dataset['train'])

# Example of processed data
print(f"Processed data (first entry): {processed_data[0]}")
