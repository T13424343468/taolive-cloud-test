using Microsoft.Graphics.Canvas.Effects;
using Microsoft.UI.Composition;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Hosting;
using Microsoft.UI.Xaml.Shapes;

namespace TaoLive.Win;

/// <summary>
/// 毛玻璃承载（v5 抽屉/浮层=透明底+blur16）：
/// Composition GaussianBlur + BackdropBrush，把模糊精灵挂进 Border 的子视觉层。
/// </summary>
internal static class Glass
{
    public static void Apply(Border host, float blurAmount = 16f)
    {
        // 已挂过不重复挂（Loaded 可能多次触发）
        if (host.Tag is string s && s == "glass") return;
        host.Tag = "glass";

        var visual = ElementCompositionPreview.GetElementVisual(host);
        var compositor = visual.Compositor;

        var blur = new GaussianBlurEffect
        {
            BlurAmount = blurAmount,
            BorderMode = EffectBorderMode.Clamp,
            Source = new CompositionEffectSourceParameter("backdrop"),
        };
        var factory = compositor.CreateEffectFactory(blur);
        var brush = factory.CreateBrush();
        brush.SetSourceParameter("backdrop", compositor.CreateBackdropBrush());

        var sprite = compositor.CreateSpriteVisual();
        sprite.Brush = brush;
        sprite.Size = new System.Numerics.Vector2(
            (float)host.ActualWidth, (float)host.ActualHeight);
        host.SizeChanged += (_, e) => sprite.Size = new System.Numerics.Vector2(
            (float)e.NewSize.Width, (float)e.NewSize.Height);

        ElementCompositionPreview.SetElementChildVisual(host, sprite);
    }
}
