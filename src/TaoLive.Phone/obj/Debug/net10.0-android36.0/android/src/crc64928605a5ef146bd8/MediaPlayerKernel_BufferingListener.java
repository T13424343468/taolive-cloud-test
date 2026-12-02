package crc64928605a5ef146bd8;


public class MediaPlayerKernel_BufferingListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.media.MediaPlayer.OnBufferingUpdateListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onBufferingUpdate:(Landroid/media/MediaPlayer;I)V:GetOnBufferingUpdate_Landroid_media_MediaPlayer_IHandler:Android.Media.MediaPlayer+IOnBufferingUpdateListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=null\n" +
			"";
		mono.android.Runtime.register ("TaoLive.Kernel.Android.MediaPlayerKernel+BufferingListener, TaoLive.Kernel.Android", MediaPlayerKernel_BufferingListener.class, __md_methods);
	}

	public MediaPlayerKernel_BufferingListener ()
	{
		super ();
		if (getClass () == MediaPlayerKernel_BufferingListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Kernel.Android.MediaPlayerKernel+BufferingListener, TaoLive.Kernel.Android", "", this, new java.lang.Object[] {  });
		}
	}

	public void onBufferingUpdate (android.media.MediaPlayer p0, int p1)
	{
		n_onBufferingUpdate (p0, p1);
	}

	private native void n_onBufferingUpdate (android.media.MediaPlayer p0, int p1);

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
