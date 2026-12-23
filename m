Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AE7606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 12:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=73Sqas3p;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IgiXmV+B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D1906070D;
	Wed, 23 Dec 2026 12:54:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T5mztkTBoUrO; Wed, 23 Dec 2026 12:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5396B60ABC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798030446;
	b=f8EmV5sUiUWFeWHe0N3EFIdrB5wz2PGfq2cJxORmTpTX9D8rzmAKwRSZTyh9XB/5+p0I
	 EL8kuemPM/UrV7wqgIHwsvc+qw3BWYrvrfFkmx29vULamZvPIUjAAbQsBjwFDY3gg+pI2
	 FEP3clG324X8n7YFAdftHA9jNnDbs0Rhg2Dyq4gv8LvgqDKlQw1MJmw4UrFANei8/kukH
	 KlFsgzjrH1YI89yEwE3RDzObpyWH4aThEyT6AldeS/qpatNOwGhSGwkszsw+bgtvxZtus
	 HFIq12sUXvmWkvQkxUly+iPYEvJEoEdS9vCGIONCSPrvNjUb6mYSJ3Kbd5Voz6KyJmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798030446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=p2o41u5XLOFxmJ0i3x4PWCw+nBR+8WGU/EgLbbhJ/PQ=;
	b=TP9TYSOYvANXWsHwrFiuco26IrQ+Ow0OnWot3/4FV2/cXdz5+iL0Hn01zhDdJBbCFbTp
	 2OneQtYhZL/ye8lvp5GGLfzvJ9dto7VY/miThh+c8zmQ7w6zTniyLot+8R+E20Q0nsw5v
	 o9EiOPYzkUOx+gwtJz9/9VMiyjZgtIrVFlYe7vm3ElCsLJPKR8j7RRu3uqb43Sjn6cSZZ
	 qYAZCvq71j5LZwGhDbmsrpaSCQfP1XKKBu3ESOwB3Qx/vDzglbWPv7SLi3S8MZN7osa/+
	 9+puBays+tS/wPx9+0oC3oPVTxeYYvbcJqwmh9ccMuTV1ywVdXch9+fw4Xu2swA6Ziw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IgiXmV+B;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798030446;
	bh=p2o41u5XLOFxmJ0i3x4PWCw+nBR+8WGU/EgLbbhJ/PQ=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=73Sqas3p6kuSG93kE4z2CJNThe18niJ1q1ydzSes9tgroWA8evlUCd1Qk4lj5ljP3
	 iSY1S+lsId40em62X66DhdxeMBr8NTnljVOqTVqF62pxncLAZeK1H3iKfjjp2IKyti
	 6Dx8NUBqBpCvojVwdTHBV+R5GAYOsNBUy6W9E4IitOcz+aV2/61TbfRRDqGKTTctsY
	 soVSGT4Brj4h4MpLI+UaXf2gmVJpK1u5XvWafy6Sxwp4y4uT9A0OE/RDRC8Sm42SJ8
	 mYn5yDjx9NCNaL06wCePo4D5mo0gJSCv1+N/NxyMCnaN7JcxtFz3aMtxxUGfrO//MR
	 ID+RSZfjS3BHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5396B60ABC;
	Wed, 23 Dec 2026 12:54:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EE7BB352
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:54:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E002660ABC
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:54:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Uq3ofnmxd12 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 12:54:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8373C6070D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.6
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=IgiXmV+B
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8373C6070D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798030444; x=1829566444;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=X8alk5bJgpTyruOav8rJmHDMFLxWaKwnzPzEt5cncY4=;
 b=IgiXmV+BD/YjcaPACk6XMZWZ3wPnk4HIcAKr295txZ1Qsd0ZH72m/ZNr
 eMb0cuWQPwJwPoJtnx/Ff16uVa0LteoF6ftZowPYXvb+F46KCYCSJP0cY
 pGEsZb8wrNm3drFBD77lrEbpyWGCYeL1MgcGbHnn3FfdaGjT43lTZr4i6
 8jkyJpLnP6oG8tCsqEFTByWvLbKfA80QSP9wWYPbtqd6arTMPii/VisUy
 05ze3e8PbSF34oXcHgUDOnYYInjHtFl1ZmhwcPkToxREFfoNvLsg9An2D
 YKv3MbdMD602JQ41BTwFIBVkjStLkDRvAEBpNscGFm48zj4kWBu3hogtx Q==;
X-CSE-ConnectionGUID: voquLG92STeN/c9noLlYXQ==
X-CSE-MsgGUID: J6rqa61lQ3Cjs1SpyDzuYg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="241568"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="241568"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 04:54:02 -0800
X-CSE-ConnectionGUID: dDr7kEG9QUOy94qdW/9uCQ==
X-CSE-MsgGUID: uhB5DpkbSACRVXQ4dz0TJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="10869706"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by orviesa010.jf.intel.com with ESMTP; 23 Dec 2026 04:54:00 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Subject: [PATCH] ice: cancel FDIR program timer on VF exit
Date: Wed, 23 Dec 2026 13:53:59 +0100
Message-ID: <20261223125359.329471-1-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_vc_fdir_set_irq_ctx() arms a 10 ms rx_tmr to wait for the FDIR
programming result, but ice_vf_fdir_exit() never cancels it.

If the VF is freed (SR-IOV disabled) before the timer fires, the
callback dereferences vf->fdir and vf->pf through the kfree_rcu()d
vf. The callback even proceeds, because ice_vf_fdir_exit() does not
clear the ctx flags, and writes ctx_done from freed memory.

On a VF reset the stale timer survives ice_vf_fdir_init(), which
clears the ctx flags without deleting the timer. The next FDIR
request then passes the ICE_VF_FDIR_CTX_VALID check and re-runs
timer_setup() on the still pending timer, corrupting the timer
wheel.

Initialize the timer in ice_vf_fdir_init() and only re-arm it in
ice_vc_fdir_set_irq_ctx(). ice_vf_fdir_exit() then cancels it with
timer_delete_sync() and clears the ctx_irq flag.

A VF reset runs ice_vf_fdir_exit()/ice_vf_fdir_init() before
ice_vf_ctrl_vsi_release(), so the ctrl_vsi interrupt can still
deliver a completion while the FDIR context is torn down. Set the
ctx_lock and the timer up once and never re-initialize them on a
reset, so the interrupt handler cannot observe a lock being
re-initialized under it or a timer being re-set up while it fires,
and drop a completion that arrives after ice_vf_fdir_exit()
invalidated the context instead of warning about it.

This reworks the timer-cancel patch from the "ice: validate VF FDIR
actions and fix raw flow and timer cleanup" series, which review
flagged for racing the ctrl_vsi interrupt during a VF reset.

Fixes: d6218317e2ef ("ice: Check FDIR program status for AVF")
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ice/virt/fdir.c | 19 ++++++++++++++++---
 drivers/net/ethernet/intel/ice/virt/fdir.h |  1 +
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.c b/drivers/net/ethernet/intel/ice/virt/fdir.c
index 244da64..bb7eb1e 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.c
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.c
@@ -1547,7 +1547,8 @@ ice_vc_fdir_irq_handler(struct ice_vsi *ctrl_vsi,
 	spin_lock_irqsave(&fdir->ctx_lock, flags);
 	if (!(ctx_irq->flags & ICE_VF_FDIR_CTX_VALID)) {
 		spin_unlock_irqrestore(&fdir->ctx_lock, flags);
-		WARN_ON_ONCE(1);
+		dev_dbg(dev, "VF %d: stale FDIR interrupt dropped\n",
+			vf->vf_id);
 		return;
 	}
 
@@ -1937,7 +1938,6 @@ ice_vc_fdir_set_irq_ctx(struct ice_vf *vf, struct virtchnl_fdir_fltr_conf *conf,
 	ctx->conf = conf;
 	ctx->v_opcode = v_opcode;
 	ctx->stat = ICE_FDIR_CTX_READY;
-	timer_setup(&ctx->rx_tmr, ice_vf_fdir_timer, 0);
 
 	mod_timer(&ctx->rx_tmr, round_jiffies(msecs_to_jiffies(10) + jiffies));
 
@@ -2453,7 +2453,12 @@ void ice_vf_fdir_init(struct ice_vf *vf)
 	idr_init(&fdir->fdir_rule_idr);
 	INIT_LIST_HEAD(&fdir->fdir_rule_list);
 
-	spin_lock_init(&fdir->ctx_lock);
+	if (!fdir->ctx_initialized) {
+		spin_lock_init(&fdir->ctx_lock);
+		timer_setup(&fdir->ctx_irq.rx_tmr, ice_vf_fdir_timer, 0);
+		fdir->ctx_initialized = true;
+	}
+
 	fdir->ctx_irq.flags = 0;
 	fdir->ctx_done.flags = 0;
 	ice_vc_fdir_reset_cnt_all(fdir);
@@ -2465,6 +2470,14 @@ void ice_vf_fdir_init(struct ice_vf *vf)
  */
 void ice_vf_fdir_exit(struct ice_vf *vf)
 {
+	unsigned long flags;
+
+	timer_delete_sync(&vf->fdir.ctx_irq.rx_tmr);
+
+	spin_lock_irqsave(&vf->fdir.ctx_lock, flags);
+	vf->fdir.ctx_irq.flags &= ~ICE_VF_FDIR_CTX_VALID;
+	spin_unlock_irqrestore(&vf->fdir.ctx_lock, flags);
+
 	ice_vc_fdir_flush_entry(vf);
 	idr_destroy(&vf->fdir.fdir_rule_idr);
 	ice_vc_fdir_rem_prof_all(vf);
diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.h b/drivers/net/ethernet/intel/ice/virt/fdir.h
index ac6dcab..3a90270 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.h
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.h
@@ -38,6 +38,7 @@ struct ice_vf_fdir {
 	spinlock_t ctx_lock; /* protects FDIR context info */
 	struct ice_vf_fdir_ctx ctx_irq;
 	struct ice_vf_fdir_ctx ctx_done;
+	bool ctx_initialized; /* ctx_lock and rx_tmr set up once */
 };
 
 #ifdef CONFIG_PCI_IOV
-- 
2.56.0

