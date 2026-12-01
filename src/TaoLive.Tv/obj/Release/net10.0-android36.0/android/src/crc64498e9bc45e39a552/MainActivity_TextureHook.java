package crc64498e9bc45e39a552;


public class MainActivity_TextureHook
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.view.TextureView.SurfaceTextureListener
{

	public MainActivity_TextureHook ()
	{
		super ();
		if (getClass () == MainActivity_TextureHook.class) {
			mono.android.TypeManager.Activate ("TaoLive.Tv.MainActivity+TextureHook, TaoLive.Tv", "", this, new java.lang.Object[] {  });
		}
	}

	public MainActivity_TextureHook (crc64498e9bc45e39a552.MainActivity p0)
	{
		super ();
		if (getClass () == MainActivity_TextureHook.class) {
			mono.android.TypeManager.Activate ("TaoLive.Tv.MainActivity+TextureHook, TaoLive.Tv", "TaoLive.Tv.MainActivity, TaoLive.Tv", this, new java.lang.Object[] { p0 });
		}
	}

	public void onSurfaceTextureAvailable (android.graphics.SurfaceTexture p0, int p1, int p2)
	{
		n_onSurfaceTextureAvailable (p0, p1, p2);
	}

	private native void n_onSurfaceTextureAvailable (android.graphics.SurfaceTexture p0, int p1, int p2);

	public boolean onSurfaceTextureDestroyed (android.graphics.SurfaceTexture p0)
	{
		return n_onSurfaceTextureDestroyed (p0);
	}

	private native boolean n_onSurfaceTextureDestroyed (android.graphics.SurfaceTexture p0);

	public void onSurfaceTextureSizeChanged (android.graphics.SurfaceTexture p0, int p1, int p2)
	{
		n_onSurfaceTextureSizeChanged (p0, p1, p2);
	}

	private native void n_onSurfaceTextureSizeChanged (android.graphics.SurfaceTexture p0, int p1, int p2);

	public void onSurfaceTextureUpdated (android.graphics.SurfaceTexture p0)
	{
		n_onSurfaceTextureUpdated (p0);
	}

	private native void n_onSurfaceTextureUpdated (android.graphics.SurfaceTexture p0);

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
