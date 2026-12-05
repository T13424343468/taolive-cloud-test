package crc64498e9bc45e39a552;


public class UncaughtCrashPeer
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		java.lang.Thread.UncaughtExceptionHandler
{

	public UncaughtCrashPeer ()
	{
		super ();
		if (getClass () == UncaughtCrashPeer.class) {
			mono.android.TypeManager.Activate ("TaoLive.Tv.UncaughtCrashPeer, TaoLive.Tv", "", this, new java.lang.Object[] {  });
		}
	}

	public UncaughtCrashPeer (java.lang.Thread.UncaughtExceptionHandler p0)
	{
		super ();
		if (getClass () == UncaughtCrashPeer.class) {
			mono.android.TypeManager.Activate ("TaoLive.Tv.UncaughtCrashPeer, TaoLive.Tv", "Java.Lang.Thread+IUncaughtExceptionHandler, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public void uncaughtException (java.lang.Thread p0, java.lang.Throwable p1)
	{
		n_uncaughtException (p0, p1);
	}

	private native void n_uncaughtException (java.lang.Thread p0, java.lang.Throwable p1);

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
