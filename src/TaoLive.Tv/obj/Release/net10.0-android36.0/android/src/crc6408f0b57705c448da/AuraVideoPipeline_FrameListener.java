package crc6408f0b57705c448da;


public class AuraVideoPipeline_FrameListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.graphics.SurfaceTexture.OnFrameAvailableListener
{

	public AuraVideoPipeline_FrameListener ()
	{
		super ();
		if (getClass () == AuraVideoPipeline_FrameListener.class) {
			mono.android.TypeManager.Activate ("TaoAura.Video.AuraVideoPipeline+FrameListener, TaoAura.Video", "", this, new java.lang.Object[] {  });
		}
	}

	public void onFrameAvailable (android.graphics.SurfaceTexture p0)
	{
		n_onFrameAvailable (p0);
	}

	private native void n_onFrameAvailable (android.graphics.SurfaceTexture p0);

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
