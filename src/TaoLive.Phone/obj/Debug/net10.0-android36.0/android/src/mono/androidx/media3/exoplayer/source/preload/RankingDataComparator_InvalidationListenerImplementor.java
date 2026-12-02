package mono.androidx.media3.exoplayer.source.preload;


public class RankingDataComparator_InvalidationListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.exoplayer.source.preload.RankingDataComparator.InvalidationListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onRankingDataComparatorInvalidated:()V:GetOnRankingDataComparatorInvalidatedHandler:AndroidX.Media3.ExoPlayer.Source.Preload.IRankingDataComparatorInvalidationListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer\n" +
			"";
		mono.android.Runtime.register ("AndroidX.Media3.ExoPlayer.Source.Preload.IRankingDataComparatorInvalidationListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", RankingDataComparator_InvalidationListenerImplementor.class, __md_methods);
	}

	public RankingDataComparator_InvalidationListenerImplementor ()
	{
		super ();
		if (getClass () == RankingDataComparator_InvalidationListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.ExoPlayer.Source.Preload.IRankingDataComparatorInvalidationListenerImplementor, Xamarin.AndroidX.Media3.ExoPlayer", "", this, new java.lang.Object[] {  });
		}
	}

	public void onRankingDataComparatorInvalidated ()
	{
		n_onRankingDataComparatorInvalidated ();
	}

	private native void n_onRankingDataComparatorInvalidated ();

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
