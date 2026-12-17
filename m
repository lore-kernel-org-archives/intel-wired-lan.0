Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBCF606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=uyGGEZK1;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3+zM2HH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6FC360E93;
	Thu, 17 Dec 2026 21:20:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vYVaLZu77N7w; Thu, 17 Dec 2026 21:20:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2093360E9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542458;
	b=FbwFwfoIxyoJRcPGCixRDsa3XZNhMsyJlQGl2ykCONQh1OixCVx4ocLE6rdysVkel8mL
	 OjnwTcz2Ek16aEp3VXI7Gw5hXGMhFON0qN1Hm2lbb2JUvq9HJYBC+VzaX54KVCqrH9BJQ
	 T5vECl51hGJ2Ko2cZlbzcf7JIJmgPUaP555bkngPLM8L6/uK7yYk2D0xOUl0lm5dfzKny
	 dpfn9fEZKqkYSlNaQlpVMRHV5hVq48Hako+EkbFGP64pXFO93VU0I0ugLrK8WDY96Ibtp
	 BtlyFzzgsoksAJNdkYXVUd/qNzwPzJzJNvR8NUEKXtF5GpbKQRhQGSukii93cbK47Qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FQr9nyTLkUBhQy6OoNLbYEmE57ikruei2zj7JW+fUTA=;
	b=oRUMBTDzO+BTHmEpfqrvQZ95eU+13FsGOnxaGMfA51tkobm2nweKYEZXDPL7SfmkUVDa
	 AdMXwLp4a4VhMaya2PwRQsdH4PtFfzaOkKWO008TaMmhEEI1PJIRD9BjsgIf/uRxUZzpj
	 xObE4ikUbfaG2/4tmXhWOoE5XE/0GjHFDmRVclQ31y2xJdCPxMBUOyMPM/3DYKLmY48/3
	 zwgvOi1JJK3AjpHAzBvh6ReMmA5jWH+Z74g0ZHCmNGfRNFXSzqXo3hcl8EmHnb+qekMsU
	 PQRoWRBUdBGUWtLfD4HTbHOrtX7gTIPLox3TjlQIspkOUs2yFz5dZHB0j/bXYSzuSlg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3+zM2HH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542458;
	bh=FQr9nyTLkUBhQy6OoNLbYEmE57ikruei2zj7JW+fUTA=;
	h=From:Subject:Date:To:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uyGGEZK1KxFUXXyr8oVTr7pgn/vrL2qwi9MgZzZIRrNjfw0W/pMriQofvk0Quplc3
	 zXhEroDf4x962j7TyJQPC+lIKZWHHzfRw2MFto4Rf02TbUtoKiXIqZWvb1F7/Txp6K
	 h30DCBiCmfeOpU8/tE3Yf1yczHtP5ZvP3bqINGp32hT/E+ySbQ6LQLHOLytQdUwgpm
	 XuAGWer5wcycyaiu25toyMUz4GteJbjakg9ZquoqmxnoL21Xh0T2fQfPQZZVXljBvW
	 YcoL0ZuOkbAY8Evh3rQBol5oEYq+b6wM0fuHWb3LtW2UZzHnc/FEXic031iwzW1xv9
	 HTQMpOJvrbEbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2093360E9C;
	Thu, 17 Dec 2026 21:20:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 95BDB111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 87CE560BB9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QQ-m9Yr4gNfb for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D71FB60B56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=f3+zM2HH
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D71FB60B56
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542453; x=1829078453;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to;
 bh=FQr9nyTLkUBhQy6OoNLbYEmE57ikruei2zj7JW+fUTA=;
 b=f3+zM2HH/fLlSWZZmTPbM/GW1eSzPhTIVvlw541otFUB4zDH5k3bRJRY
 52hPoIF711q56qC+3e7OJB02GqwAXRC5CuOLmCKs5Z0YZM+gQDv93ZDxT
 e4r5sf/emHWpj2+wBfkVp87KBEgR0DeVDAkr6i3gLs57r/3F3TZOrqAwq
 Vb8gS2FxdJlQRDxa7u9P/oABrPBuy10LClfcMmcp4t7Oi/q1rVc1Q3hYU
 vgLSGE18BoAHOiz0nVbZ6oZeESLkA4vptUt1rh5kD/9NcU7Mf9SB341CY
 EwbLey6PPUZx+fmYWEoaHAXg6LtNIuD0590s2UbFH/ALIC8LbR4TapQDY g==;
X-CSE-ConnectionGUID: hEmDH5jfQ5a8vA7bjaJj3Q==
X-CSE-MsgGUID: Vw4TUL5vR5CrUYlFbFwnSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690342"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690342"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:51 -0800
X-CSE-ConnectionGUID: NdWTqo0fSkKylN9MzWFprw==
X-CSE-MsgGUID: 8vxTzohkR3a8y8nbxXpnhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953534"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:50 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Subject: [PATCH iwl-next v7 0/8] ice: E825 timer adjustment fixes
Date: Thu, 17 Dec 2026 13:20:32 -0800
Message-Id: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOTW6DMBAF4Ksgr+Nqxr+QVe9RdWHsoXGaQAWEp
 oq4ew1tFURVurE0tud778Y6aiN1bJ/dWEtD7GJTp8HuMuYPrn4hHkOamQBhEITgx1dOudDpkMD
 7eCbfXOqeWg7Gow4Egqxhaf2tpSpeZ/qJxfcTr+nas+evl+5SHsn3kzz9PcSub9qPucWA88Z3o
 Pw7cEAOnAopDIgKAprHmO5PD745zzGDuEOIG80HkaDcQgBvg8VCL6Bd9gPIf4DCS22dpSBVsW4
 il03sBiTnJuSUz40TvyG1hPINSCUInA9YqNKmYmtI3yGBagPSE6RcRQFtpUGtIbOEzAZkJog8O
 ou5L3O3hMZx/ASkIvCyigIAAA==
X-Change-ID: 20261022-jk-e825-e830-timecounter-06c15de02e76
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>, 
 Anthony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Przemyslaw Korba <przemyslaw.korba@intel.com>, 
 Grzegorz Nitka <grzegorz.nitka@intel.com>, 
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
 Maciej Machnikowski <maciej.machnikowski@intel.com>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 vadim.fedorenko@linux.dev, Jacob Keller <jacob.e.keller@intel.com>
X-Mailer: b4 0.17-dev-67df5
X-Developer-Signature: v=1; a=openpgp-sha256; l=17982;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=hgpGFDdh7fUtrhQg6BQuyYHudeZOJtKA1fydM3nxh/o=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVINXcvdx5fzbuDNL9J1HcMfPsCePjv0+4O3TL8Ocsb
 l04p2BvRykLgxgXg6yYIouCQ8jK68YTwrTeOMvBzGFlAhnCwMUpABORWc7wz6zt0gm/c8lzv0qf
 mLTivOLfFsNDFx1uLTRca3kimNEx9R0jQ0NpY8CtpwUpG3RfXCy/39Okr/xOvm/ZxFJZDaVDrTV
 hHAA=
X-Developer-Key: i=jacob.e.keller@intel.com; a=openpgp;
 fpr=204054A9D73390562AEC431E6A965D3E6F0F28E8
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recently we've had reports of bad timer adjustment on E825. This series
fixes the issues by replacing direct timer adjustments with a struct
timecounter to maintain the phase in software instead.

To motivate this, the following is an analysis of how the E825 PHY
timestamps function.

    The ice driver maintains PTP clock time in the MAC with a 96-bit
    register. Timestamps are captured in the PHY which only stores 64
    bits, only including the lower 32-bits of nanoseconds. The driver
    performs clock adjustments using a hardware timer command mechanism,
    where the clock adjustment is programmed into shadow registers in
    both the MAC and PHY, and then a timer command is initiated to
    synchronously update the timers.

    Since the PHY only maintains the lower 32 bits of nanoseconds,
    adjustments are also limited such that the maximum atomic adjustment
    is ~2.1 seconds (2^31-1 nanoseconds).

    For large offsets, the driver uses a non-atomic flow where the
    current time is read, an adjustment is applied in software, and then
    written back. This necessarily loses some elapsed time, which
    applications must deal with. For particular servo configurations,
    where the parameters are tuned for a very slow servo, this error can
    take a long time to finish correction.

    On E825, the adjustment in the PHY does not always work reliably.
    The reason for this is subtle, and is a quirk of how the timestamps
    are actually generated. The timestamps for Tx and Rx packets come
    from the PCS timer rather than directly from the PHY timer. The PCS
    timer is derived from internal PHY signaling.

    To keep the PCS timer and PHY timer in sync, every few cycles
    (testing seems to indicate every 8 cycles) the PHY timer is copied
    to the PCS timer. On other cycles, the PCS timer is incremented by a
    value determined from the PCS clock rate.

    Crucially, the copy of the PHY timer is skipped if the current value
    of the PHY timer is lower than the PCS timer (*and* on this cycle
    the regular PCS clock increment is also skipped).

    During normal operation, the PCS timer will tick from its own source
    for 7 ticks then copy the PCS timer. If the PCS timer is slightly
    ahead, then PHY timer update is skipped, and the PCS timer skips an
    update every 8 clock cycles until it is back in alignment with the
    PHY timer.

    Unfortunately, this hardware logic did not take into account manual
    adjustments to the PHY. If the PHY timer is adjusted backwards, (or
    if a forward adjustment causes the PHY timer to overflow), the PHY
    to PCS sync will not occur again until the PCS timer wraps back
    around to zero. In the worst case, an adjustment could land the PHY
    timer to just below the PCS timer just after it wraps around. PHY to
    PCS syncs would stop for ~3.6 seconds.

    During this time, the Tx and Rx timestamps will read from the PCS
    timer. These timestamps will be fed into the timestamp extension
    algorithm which will produce incoherent results, and data will be
    fed into the PTP application servo. During the invalid window,
    faulty timestamps will cause the servo to steer incorrectly, likely
    away from the true target time. After the PCS timer synchronizes
    again, the timestamps will return to normal. However, the servo may
    have steered the clock incorrectly. In default ptp4l configurations,
    direct clock adjustment is only performed once during startup. This
    forces the application to use frequency slewing to correct any
    remaining offset. With slow servo parameters, this can take a *very*
    long time. In some setups, we had reports of taking several minutes
    to nearly an hour before stabilizing, and in some configurations the
    servo was unable to ever recover.

    Note that adjustments work properly on the MAC timer, and indeed on
    the first-layer PHY timer value that the driver can read over the
    sideband queue. Only the PCS timer (which is inaccessible to the
    driver) fails to adjust. This made tracking the precise origin of
    the failure difficult.

Testing shows that pretty much all "negative" adjustments and about half
of the positive adjustments can trigger this failure. It is also
difficult to see without using extremely slow servo parameters. With a
servo tuned for fast reaction, the incorrect timestamps will cause some
difficulty in the first adjustment, but the servo will quickly correct
and recover within a few seconds at most.

I used the following P/I servo parameters in my testing:

    pi_proportional_const 0.60
    pi_integral_const 0.001
    pi_proportional_scale 0.0
    pi_proportional_exponent -0.3
    pi_proportional_norm_max 0.7
    pi_integral_scale 0.0
    pi_integral_exponent 0.4
    pi_integral_norm_max 0.3

In particular, the pi_integral_const will force the servo to be very
slow at reacting.

Even trying to compare the MAC timer with the Tx and Rx timestamps is
not trivial. There is no mechanism to synchronously read the MAC timer
along with a timestamp. Additionally, timestamp extension makes this even
harder to track. The MAC timer is immediately adjusted and the cached PHC
time is updated. Normally timestamps from before the adjustment should
reasonably convert, however if the adjustment is large enough the timestamp
can flip to being detected as "in the past" and in the worst cases the
resulting extended timestamps will have a second sudden jump of -4.2
seconds before the PCS timer adjustment is applied and things settle. All
of this while being fed into a servo trying to steer the clock can make it
difficult to understand what is going on.

With that background out of the way, here's a summary of the patch content:

First, the SO_TX_TIME support in ice_tx_map() is adjusted to compute the
timestamp from the full nanoseconds instead of only the sub-second portion
of the timestamp.

Next, the PTP callback functions are adjusted to check that the PTP state
is ready. This makes them fail early if the driver is resetting or enters
an error state. This isn't a complete synchronization fix as it doesn't
protect against an already-running command when a reset starts. More work
is underway to investigate and determine the best synchronization solution.

Next, the timestamp extension logic is refactored to store the cached
PHC time value inside the ice_adapter structure under a new ice_phc
structure which will be used to store timecounter data. This change
reduces the number of threads that need to perform timestamp extension
and makes introduction of timecounter simpler as it gives a natural
place for accessing the structure and simplifies modifications to the Rx
hotpath in particular. This does further solidify the dependency on the
clock owning PF.

Finally, the driver is modified to allow use of a timecounter for
representing the time instead of directly adjusting the phase in
hardware. Frequency adjustments continue to be handled in hardware.

For now, only the E825 hardware is switched over. The legacy implementation
remains for supporting older installations. In particular, the PTP VF Rx
timestamping support does not yet work with the timecounter. Switching
everything at once would mean delaying fixing E825. Older versions of this
series also adjusted E830, but it has now been deemed not suitable due to
disabling the Rx timestamping on VFs.

Because the timecounter already exists within the kernel, it was deemed the
best solution, despite its trade offs required for implementation. I'm
open to other alternative fixes if anyone has a better solution. One key
thing is that we need the 32-bit cycle counter mask in order to enable
timestamp extension, but this means we effectively (mostly) ignore the
upper 32-bits of the MAC timer when they could be used for tracking time
over the wraparound. Sashiko is not happy about this dependency on
requiring the periodic 2 second check on the clock owner, and complains
about ways it could break if that stops. I've considered either adding new
functions to the timecounter, or implementing an alternative structure but
decided it is best to start with timecounter and await feedback.

Finally, as suggested by Vadim, refactor the driver away from a kthread to
use the .do_aux_work instead, now that we have no other dependency on
needing a thread per PF.

This series fixes a separate issue from [1] and does not *directly* depend
on it. The fixes in that series are necessary but not sufficient to
completely eliminate PHY timer desync issues on E825.

One final note, the conversion to timecounter supersedes the changes
from [3], and that patch has been removed from more recent versions of
that series. The reset partially helped, but was only applied to the
non-atomic settime interface. In particular, the settime interface was
vulnerable to the same PCS issue, but the PHY soft reset *does* clear
both the PHY and PCS timers back to 0. Performing a reset after the
adjustment will force both timers back to zero and then perform a
forward adjustment that won't trigger the failure condition. However,
attempting to add this reset to *every* timer adjustment comes with
unnecessary delay since the whole process takes a long time especially
with the PHY soft reset. It was ultimately deemed as not a proper fix
suitable for deployment.

Link: [1] https://lore.kernel.org/intel-wired-lan/20260925222824.270640-1-grzegorz.nitka@intel.com/
Link: [2] https://lore.kernel.org/intel-wired-lan/20261013091235.1423979-1-sergey.temerkhanov@intel.com/
Link: [3] https://lore.kernel.org/netdev/20261008215614.1987250-16-anthony.l.nguyen@intel.com/

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
Changes in v7:
- Once again drop the Tx  tracker reset, since it apparently raises far too
  many concerns from Sashiko. We need to address those in a separate
  series. The issue is long standing and the higher resets are rare enough
  in production that it hasn't been a widely reported issue. I'd be happy
  to take this patch, but I suspect the maintainers would prefer to wait
  until we have a complete fix.
- Remove the attempt at suspend/resume fix. This should be investigated,
  but a proper fix will take time, and its not really any worse than the
  existing situation.
- Add patches to remove the kworker and convert to .do_aux_work at the end
  of the series.
- I did *not* change the cross timestamping, since it looks like it will be
  more difficult and ugly to wrap and repeat the adjustment. I am also not
  sure its a real issue since we do not actually change the physical MAC
  timer so the flow either sees the new or old phase offset, and the time
  value captured would be extended properly either ordering. Either it sees
  the old phase or the new phase. Wrapping the entire process in a seqcount
  retry loop is very ugly for what appears to be no benefit to me.
- Link to v6: https://patch.msgid.link/20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com

Changes in v6:
- Replace the PTP port initialization patch with one that cleans up the PTP
  initialization more completely, including re-ordering PTP clock init to
  after the port initialization steps.
- Re order the PHC fields to hopefully get better cache alignment.
- Bring back the Tx tracker reset fix since it was annoying me to not have
  it.
- Use ice_ptp_reset_cached_phctime instead of ice_ptp_update_cached_phctime
  when resetting the time at init or rebuild.
- Clear the update_time values when the clock owner tears down or fails
  rebuild.
- Avoid accessing cached_time in timecounter mode
- Go back to ktime_get_boottime() and fix suspend/resume to track the time
  lost from suspend and reset the PHC appropriately.
- Only check the update_time once per napi-poll for Rx instead of every
  packet.
- Create a gettimex64_tc implementation and use the seqcount and
  timecounter_cyc2time, saving a register write and reading the time under
  the seqcount for consistency. I'm not sure this is really any different,
  but hopefully AI complains less.
- Cleaned up some ice_ptp_init_time calls to avoid unnecessary timespec
  conversions.
- Link to v5: https://patch.msgid.link/20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com

Changes in v5:
- Rebase on top of the new lock changes I proposed recently
- Split some of the fixes out for clarity
- Drop the patch about exiting callbacks early. This needs more work and
  I believe we need to integrate it properly with the new ptp_lock.
- Drop the ETF fix that was submitted separately and already merged.
- Rely on the ptp_lock instead of creating yet another separate mutex.
- Rely on the ptp_lock instead of creating yet another separate mutex.
- Switch back to CLOCK_MONOTONIC since complains about CLOCK_BOOTTIME vs
  suspend. Note that it is likely suspend/resume does not work well, but I
  believe that is pre-existing and not related to this change.
- Rebase on top of Przemek's devlink adapter work, including access to the
  ice_hw pointer for the MAC type when setting the timecounter mode.
- Don't convert E830 to timecounter, since it isn't required for
  correctness and bricks Rx timestamping. I plan to address that limitation
  in follow up work.
- Link to v4: https://patch.msgid.link/20261118-jk-e825-e830-timecounter-v4-0-0acd194b7357@intel.com

Changes in v4:
- Use the seqcount_latch_t for legacy mode as well as timecounter mode
- Fix the locking on failure in ice_ptp_rebuild_owner()
- Use ktime_get_boottime() for the update_time
- Link to v3: https://patch.msgid.link/20261117-jk-e825-e830-timecounter-v3-0-87ea4c86a249@intel.com

Changes in v3:
- Fix locking for periodic output signal configuration
- Use ktime instead of jiffies for cached PHC time check and staleness
  check on Tx timestamps
- Use last cached PHC time and ktime to reset clock after a reset instead
  of reading the reset time at the end of ice_ptp_prepare_for_reset().
- Link to v2: https://patch.msgid.link/20261113-jk-e825-e830-timecounter-v2-0-9c357a7ed349@intel.com

Changes in v2:
- Replace the seqlock_t with a seqcount_latch_t and a mutex that protects
  serialization of the periodic update with the direct updates from the PTP
  hardware clock callbacks.
- Replace use of "0" as a canary value of cached_time and apply the
  cached_jiffies stale discard check to both Tx and Rx timestamps.
- Fix the rx_hwtstamp trace to record the timecounter values and properly
  use the same copied value of the cached_time on non-timecounter devices.
- Fix the SO_TX_TIME support on E830 to account for timecounter phase
  offset.
- Modify ice_ptp_read_cycles() to always read and report the full timer
  value, enabling proper phase calculation even as the MAC timer rolls
  over.
- Add ice_phc_get_phase() to compute the timecounter phase, currently used
  only by SO_TX_TIME, but likely necessary for VF Rx timestamping in the
  future.
- Disable VF Rx timestamping support for devices using the timecounter.
  This will need some investigation and virtchnl development work to enable
  properly, which I plan on doing in a different series. I don't like
  regressing this, but I don't have a simple alternative. I don't believe
  that simply accounting for the phase in the GET_TIME would be sufficient,
  as I am not certain it produces the correct math in the iavf timestamp
  extension algorithm.
- Fix the phase offset calculation in ice_ptp_cfg_perout(), computing the
  timecounter domain first before adding the 500 msec.
- Separate the E830 ETF fix out to its own patch, as it seems like the
  driver is incorrectly programming all ETF timestamps.
- Add a patch to have all the PTP callbacks check for the PTP ready state.
- Target net-next despite being a bug fix since this is unlikely to be
  accepted to net due to the scope.
- Link to v1: https://patch.msgid.link/20261023-jk-e825-e830-timecounter-v1-0-e932602f0d16@intel.com

---
Jacob Keller (8):
      ice: initialize SRCU first in ice_adapter_init()
      ice: clean PTP initialization order
      ice: mark all port Tx trackers stale not just owner
      ice: store cached PHC time in ice_adapter
      ice: use struct timecounter for E825
      ice: E822: move ov_work to system_unbound_wq
      ice: move ice_ptp_periodic_work to before ice_ptp_set_caps
      ice: convert ice_ptp_periodic_work to .do_aux_work

 drivers/net/ethernet/intel/ice/ice_adapter.h   |   54 +-
 drivers/net/ethernet/intel/ice/ice_dpll.h      |    2 +
 drivers/net/ethernet/intel/ice/ice_gnss.h      |    2 +
 drivers/net/ethernet/intel/ice/ice_ptp.h       |   40 +-
 drivers/net/ethernet/intel/ice/ice_trace.h     |   18 +-
 drivers/net/ethernet/intel/ice/ice_txrx.h      |    5 +-
 drivers/net/ethernet/intel/ice/ice_txrx_lib.h  |    2 +-
 drivers/net/ethernet/intel/ice/ice_adapter.c   |   35 +-
 drivers/net/ethernet/intel/ice/ice_ethtool.c   |    1 -
 drivers/net/ethernet/intel/ice/ice_lib.c       |    2 +-
 drivers/net/ethernet/intel/ice/ice_main.c      |    2 -
 drivers/net/ethernet/intel/ice/ice_ptp.c       | 1115 +++++++++++++++---------
 drivers/net/ethernet/intel/ice/ice_txrx.c      |   13 +-
 drivers/net/ethernet/intel/ice/ice_txrx_lib.c  |    8 +-
 drivers/net/ethernet/intel/ice/ice_xsk.c       |    6 +-
 drivers/net/ethernet/intel/ice/virt/virtchnl.c |    7 +-
 16 files changed, 869 insertions(+), 443 deletions(-)
---
base-commit: 376cb9b11923e35b97acd38957ef4236103d36e2
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git dev-queue
change-id: 20261022-jk-e825-e830-timecounter-06c15de02e76

Best regards,
--  
Jacob Keller <jacob.e.keller@intel.com>

