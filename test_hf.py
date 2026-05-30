from huggingface_hub import model_info

try:
    info = model_info("runwayml/stable-diffusion-v1-5")
    print("Success! Model ID:", info.modelId)
except Exception as e:
    print("Error fetching model info:", type(e), e)
