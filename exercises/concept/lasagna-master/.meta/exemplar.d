module lasagna_master;

int preparationTime(in string[] layers, int averageTime)
{
    return cast(int) layers.length * averageTime;
}

void quantities(in string[] layers, out int noodles, out double sauce)
{
    noodles = 0;
    sauce = 0.0;

    foreach (layer; layers)
    {
        if (layer == "noodles")
        {
            noodles += 50;
        }
        else if (layer == "sauce")
        {
            sauce += 0.2;
        }
    }
}

void addSecretIngredient(in string[] friendsList, string[] myList)
{
    myList[$ - 1] = friendsList[$ - 1];
}

void addLayer(ref string[] layers, string layer)
{
    layers ~= layer;
}

double[] scaleRecipe(in double[] amounts, int portions)
{
    double[] scaled;

    foreach (amount; amounts)
    {
        scaled ~= amount * portions / 2;
    }

    return scaled;
}
