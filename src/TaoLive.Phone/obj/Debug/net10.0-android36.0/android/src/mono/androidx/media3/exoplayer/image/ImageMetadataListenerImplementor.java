package mono.androidx.media3.exoplayer.image;


public class ImageMetadataListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.image.ImageMetadataListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onImageAboutToBeAvailable:(JLandroidx/media3/common/Format;)V:GetOnImageAboutToBeAvailable_JLandroidx_media3_common_Format_Handler:AndroidX.Media3.ExoPlayer.Image.IImageMetadataListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.ExoPlayer.Image.IImageMetadataListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", ImageMetadataListenerImplementor.class, __md_methods);
	}

	public ImageMetadataListenerImplementor ()
	{
		super ();
		if (getClass () == ImageMetadataListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.ExoPlayer.Image.IImageMetadataListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", "", this, new java.lang.Object[] {  });
		}
	}

	public void onImageAboutToBeAvailable (long p0, androidx.media3.common.Format p1)
	{
		n_onImageAboutToBeAvailable (p0, p1);
	}

	private native void n_onImageAboutToBeAvailable (long p0, androidx.media3.common.Format p1);

	private java.util.ArrayList refList;
	public void monodroidAddReference (java.lang.Object obj)
	{
		if (refList == null)
			refList = new java.util.ArrayList ();
		refList.add (obj);
	}

	public void monodroidClearReferences ()
	{
		if (refList != null)
			refList.clear ();
	}
}
