Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3D4606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=xIvtLXP3;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OX9birS6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AE7180F20;
	Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qLT9nFXPcxxZ; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A6E681E55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169506;
	b=YJazC+FVlVcFY3kKwpJV5Z1MFMhUziTZorqvfSgoZbXQtKTw9DY3NrZVfE6sBz28OtSL
	 rB7vrLhyYC2r/wsXz8U1xPakiw0yMv0/4CvuxaD7s0f3DZYyBHFZRlbJSU8Sz/FYDB1nS
	 UngWjjsy/3lZ3vuMD6adfLYq3l7ayGsDzkGxwsDncJ4sX4yoaK8qxMhBe6pKHaVc4WSvF
	 yMF/oo792PBhkRJl3J4uyHr5uNFfTlO3dFx6O4iVQhyufXQEJbm7tqp4RbwR4rA18ojKf
	 bsmPOkLwFbSNoFsoBHskPYq06i90dR1vVMjqZGOXpruguH496nwoiIS+ZyarExQZRFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UtF3k2sTeHtk+M9tHrkd0DW13bHJsqp10/yeokke/c4=;
	b=CfirW/CsyDg2Yb+lM+sbXAAJjOZ32Q3sAqCHwr71WxooOdQRCfnl/qnVVmx1LSMRy8zE
	 b6MV3QAtZXPfdHPy3B3EJ+RBWV8nlbGys3GYFsiKmiJ7q2YiCUL1gOxcmoDpMG0dyysCN
	 lgsTIHCkanf308dzI3EHDZMQodcMOhU4JrUQHlc7fTdj6RUZEN4SriFX3QAGpUwU7/gKq
	 vAQ2ockKhAsnpX2X0YgJy+Tu6nSJ4MU7ipBCjKaSHY6Jf6K1P037mZGsZiIucnciBG27Z
	 sLphPyroxM82CaPKUWf2/ktSTggSl/f3rPzmlJTVVo/u6w54oawxM12zCbxKjGEZ42w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OX9birS6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169506;
	bh=UtF3k2sTeHtk+M9tHrkd0DW13bHJsqp10/yeokke/c4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xIvtLXP37araLyjbBNhd4WC/bGYXJUVE7eNK8wX4LeTArQbIis02s8yz69qDaLgir
	 taHhm0Ih8xEBTMchV17w41j5wz+tnnO2z76Ts/pyAys+O79TAMbht4MkxOo7ch2/VG
	 RrhxpLf8sMq0eq0AKZbCuIR+19hjq58Hx0RhSWMvWxdZCa4ogbP0OKkW14XisUX9xG
	 iBXVlglldfOgkUvz2JEVZW2poRDX1DtIpuha9WWtkKvIigsI5mCvIWwHiCxnr05zU0
	 nI2Cm/mHEfzh3zndiopBwxzkqt2QGeqXJVrZWZJLKwtf/P4wacH2zuAh/fzGPW3hFC
	 0NWo9y6yiv+xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A6E681E55;
	Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 742152BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59D8780F66
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YfUSmJvMjo9R for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 370B780F20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=OX9birS6
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 370B780F20
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169504; x=1827705504;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=UtF3k2sTeHtk+M9tHrkd0DW13bHJsqp10/yeokke/c4=;
 b=OX9birS6vq5isVFTQXoxXpaRVKAlv+weSkxsIGF3mf4XzZMsWbPy1TQA
 CnL0bTTtLcxVNC3Oenv6B/r8xaUdyu/mJj5a1OQdFfC6O2FUjrOty4un4
 kXgCYJQqD5jmnrDl20/2Ww8v3M5z4646lCLgMAecM84i8k6EbHjbH4Zdg
 KwsZfUdnz9LqiHVoWIhSumOKvg24dtr8d1NsRlthA6oXC5hHlXBYrNU5M
 +fvyzO+ddyssZ+qgcuHBJ/X5JmTPluXiH1AX+e+Sdla862vAF2jl0Ik/f
 u8P8+Rb05CPqeKw6zUor9L91O4rqTe2ZQUDkQgzfcJeFxSq8sItQdvID9 Q==;
X-CSE-ConnectionGUID: PUMDtX1FTiuuAF6sHuYlBw==
X-CSE-MsgGUID: A/Q2ToueTxWJ6bj6zhZyjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068563"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068563"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: fsNYP7D6QU60J1BeMitU0Q==
X-CSE-MsgGUID: NT6hzThoQn6ByN/rKZd9zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540894"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Przemyslaw Korba <przemyslaw.korba@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Maciej Machnikowski <maciej.machnikowski@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>
Subject: [PATCH iwl-next 0/7] ice: PTP: cleanup locking
Date: Tue,  1 Dec 2026 15:57:46 -0800
Message-ID: <20261201235753.553929-1-jacob.e.keller@intel.com>
X-Mailer: git-send-email 2.56.1.663.g77904e546de3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This "series" is an attempt at cleaning up the PTP locking within the ice
driver after seeing a number of upcoming fixes introducing multiple new
mutexes, rwsem, and other locking primitives.

Only the first patch is "real" and intended to be applied. It conflicts with
work on the dev-queue including the following patches/series:

- ice: fix PHY port restart serialization
  https://patchwork.kernel.org/project/intel-wired-lan/patch/20260925-jk-e825c-timestamp-processing-logic-fixes-srcu-v3-3-6532598e8da8@intel.com/
- ice: Protect the control PF pointer with RCU and a rwsem
  https://patchwork.kernel.org/project/intel-wired-lan/list/?series=1184548
- ice: store cached PHC time in ice_adapter
  https://patchwork.kernel.org/project/intel-wired-lan/list/?series=1215534

In particular, this heavily conflicts with the "Rework usage of the control
PF pointer in struct ice_adapter" series which introduced the ctrl_pf rwsem
to protect the ctrl_pf using RCU and a read/write semaphore.

At present on dev-queue the PTP core of the ice driver has the following
locks and synchronization mechanisms:

- PFTSYN_SEM, the hardware semaphore for protecting the PTP timer commands
- ctrl_pf_lock, a rwsem for protecting access to the ctrl_pf pointer in
  combination with RCU, and which is acquired for reading whenever
  ice_ptp_lock acquires the PFTSYN_SEM semaphore register.
- ps_lock, a mutex for serializing all of the port PHY restarts
- phc.lock, a mutex for protecting access to the PHC timestamp extension
  logic since the introduction of the timecounter support.

This series goal is to merge all of these into a single ptp_lock mutex,
which replaces the PFTSYN_SEM and serializes all of the access for PTP,
including timer commands, the PHC fields, and serializing the PHY start/stop
sequuences. I also plan to follow up this series with fixes to protect the
PTP state properly (as reported by Sashiko) but I want to wait until the
other patches in dev-queue have stabilized on top of this work.

Note that there are also the cgu_synce_lock and the cpi_phy_lock mutexes but
I did not investigate to confirm how those were used or whether they could
be replaced by the simpler global ptp_lock mutex.

The first patch replaces the PFTSYN_SEM with the mutex, and completely drops
the ice_ptp_lock() and ice_ptp_unlock(), in favor of the
ice_hw_to_ptp_lock().

The following squash! patches are intended as hints to the authors of the
other work (mostly myself and Sergey) on what needs to be done to the
relevant patch to align with this goal. In particular this has the most
conflict with the RCU work from Sergey, as I propose that we should switch
to sleepable RCU (reusing the already existing SRCU context that was made
for the port list), as this can guarantee lifetime of the ctrl_pf for
sleepable users instead of needing the rwsem.

After discussion with Tony, I believe he will eject the series that conflict
from the dev-queue, and we'll need to resend new versions with the relevant
squashed fixes included. I am working on a respin of the timecounter work
that is based on just this and the recent net fixes, with the hope that we
can send it to next soon. Ideally that series will include this patch so
that we avoid the introduction then removal of the PHC lock.

A couple of notes::

1. The full series will not import or apply directly. The first patch is
   intended to go near the root of dev-queue. I have it applied on top of
   the recent PTP semaphore fixes from Maceij and Grzegorz, since we want
   those to go through net as simple fixups.

2. This is targeted at iwl-next instead of iwl-net, even though some of the
   impacted fixes originally targeted net. I think thats ok, since this
   really requires some time to stabilize and most of these fixes have
   already been delayed a while anyways and are cleanups for theoretical or
   rare problems.

3. "ice: Cache struct ice_hw pointer for split register reads" has a merge
   conflict that cannot be easily shown with a squash! patch. When rebasing
   it, we must make sure that the merge resolution does not return the
   unnecessary guard() or rcu_read_lock(). The path already holds the
   ptp_lock mutex and thus has its ctrl_pf/ctrl_hw lifetime guaranteed.

4. "ice: Reject PTP access without a control PF" has a merge conflict that
   cannot be easily shown with a squash! patch. Similar to above, make sure
   the rebase resolution does not reintroduce the guard() or rcu_read_lock().

5. "ice: Annotate PTP control PF lock handoff" should be dropped entirely,
   since the annotations no longer matter with the locking simplification.

6. "ice: Release control PF lock before RCU wait" can be dropped as the
   relevent change should just be squashed directly into the "ice: Clear the
   control PF pointer when the control PF is removed"

Jacob Keller (7):
  ice: PTP: replace PFTSYN_SEM HW semaphore with mutex
  squash! ice: fix PHY port restart serialization
  squash! ice: Protect the control PF pointer with RCU and a rwsem
  squash! ice: Clear the control PF pointer when the control PF is removed
  squash! ice: Document control PF lock ordering
  squash! ice: store cached PHC time in ice_adapter
  squash! ice: use struct timecounter for E825 and E830

 drivers/net/ethernet/intel/ice/ice.h         |  31 +++++++---------
 drivers/net/ethernet/intel/ice/ice_adapter.h |  28 ++++++---------
 drivers/net/ethernet/intel/ice/ice_dpll.h    |  13 +------
 drivers/net/ethernet/intel/ice/ice_ptp.h     |   1 -
 drivers/net/ethernet/intel/ice/ice_ptp_hw.h  |   6 ----
 drivers/net/ethernet/intel/ice/ice_adapter.c |  17 ++++-----
 drivers/net/ethernet/intel/ice/ice_ptp.c     | 202 +++++++++++++++++++++++++++++++++++++++++++++++++++------------------------------------------------------
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c  | 162 +++++++++++++++++-------------------------------------------------------------------
 drivers/net/ethernet/intel/ice/ice_txclk.c   |  12 +++----
 9 files changed, 171 insertions(+), 301 deletions(-)

-- 
2.56.1.663.g77904e546de3

