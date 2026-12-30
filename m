Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F41606A684
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6GTE1UYa;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yse2khuC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65EEB40598;
	Wed, 30 Dec 2026 15:29:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EsYnYCjFLbww; Wed, 30 Dec 2026 15:29:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 60EBC40581
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798644570;
	b=ScijaAxdJ8x4QNKb4EUT5n29b/pvg+pp2DqAPRZzOVMQfzIGQjf8IZGt58RdAeppgN6j
	 N9I7EQf4fsXwLagB3Ea4Pb1e+RN+kCmnWTMCMHRsGV+5taaaOItNW2LFB1dQv/IojXJvn
	 eG0MwxvFVcBgHYLYd97NAwL8tWxZ4FXgbckhupa56cTwxiXDc11LiQtifX8lJ94AntiBb
	 icQPNceiQmiaQeR1JxKwu1VRzxdAv8YIDQw/kCvOs+rJueXg4P7Mtf7dadCifV0Q+t+mn
	 skiBMkKp36vcfx9YVVgs/mYbcf0/MgJgrfmRdnJdiZJsYxHjWfcJj1K0ALxOuuPYBKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798644570;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=29QtX5tc0te5R2f5trt8fCrCV5kRQxefikqJe17fG9U=;
	b=mrttBsQBYCoF2RM6Rw6Nhk6zsP4fr540BlYJtOwObXEGebrpq1aHqL+EXkR7b8jS9l61
	 88XXa0ukiVMqNTcKSX5+76XZcrNXYFqVOijzV/fCPT/Y22wTPNafMMBfZHz7YrZl24OyG
	 dtK/xvb6DKhs2JVEfBc6VkmuzCsOWhMC5iLeozvOmzPhaZursvqpJa1XJE5fgBv1+sChi
	 swfybCgafCFIlcRIODhyENhaOp0j1tbHeEUwpRGq74Wm7Harj01kdQ+MZwklhWFDkvUcu
	 k25Hn3pPyZ91lbEUm5Jyf3zWM4oGpA/j9GFBDxHnnzMc+kTMuacXvgihRng1CNAX0ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798644570;
	bh=29QtX5tc0te5R2f5trt8fCrCV5kRQxefikqJe17fG9U=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=6GTE1UYa3vwoUYRxsbwWQfn3UtZoEoL5Q4knJN7AbUIz2atwdTcw+ltwufJVbIR66
	 wRYw6K7PAnIJCx7oUgtxHcXz6FHQKkBf1pqkc23HJtJjcbWhp9xcjH9bB+3P3bgg6E
	 NkF4KUiihKpM48XvLv2I6mOSEVhkmb1faygFW0WUMiS+HqATYSsgkQhKur5Qtznn4p
	 RMmVAJF6Pu7UtVXiBbUTKh31INf4wtKbWpfKrmrMXUsLYJNobkDNGbMurnC4RGUleq
	 VFm3hn8iX8JXJdOtRa4LQk0kxVQ5YudN/4CmJaepxxY5LfIwqCFKPucJh8DiQ2IvxB
	 Q1kO6FuB/KQkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60EBC40581;
	Wed, 30 Dec 2026 15:29:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 83E1B3F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:36:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6781A606B9
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:36:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DC52Xay3p2_n for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 11:36:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6CBFD606A0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=vnagare@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=Yse2khuC
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6CBFD606A0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798630569;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=29QtX5tc0te5R2f5trt8fCrCV5kRQxefikqJe17fG9U=;
 b=Yse2khuCdWo922AeLoHPmqMvp0SdYOmIS5JYlCS4UBmBO/jFJHe73iEOQZ3sqq1TfxpBdu
 Fuo9nHatgzE4XVcCXHSNfbyWGXVhaEYS16OSF8vXnKuxyXfviTTENaE1AXk7ChiwP0u2Iy
 cxNwBdH3xbI/A9kJER3OqGMaMCfshzg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-684-Kc9jPymJMpGlXPB5dmtpmA-1; Wed,
 30 Dec 2026 11:36:04 +0000
X-MC-Unique: Kc9jPymJMpGlXPB5dmtpmA-1
X-Mimecast-MFC-AGG-ID: Kc9jPymJMpGlXPB5dmtpmA_1798630562
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 619C5180035E; Wed, 30 Dec 2026 11:36:02 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3D1E81956088; Wed, 30 Dec 2026 11:36:00 +0000 (UTC)
From: Vaibhav Nagare <vnagare@redhat.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 konrad.knitter@intel.com, gorcunov@gmail.com, nagarevaibhav@gmail.com,
 Vaibhav Nagare <vnagare@redhat.com>, stable@vger.kernel.org
Subject: [PATCH net] ice: fix use-after-free in ice_remove() on an
 unresponsive device
Date: Wed, 30 Dec 2026 17:05:56 +0530
Message-ID: <20261230113556.1410774-1-vnagare@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: uGC-3o0mvgI3f9Ta0FGZ-AWmMRobirdyOJ-6RfE15pw_1798630562
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-Mailman-Approved-At: Wed, 30 Dec 2026 15:29:26 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cyrill Gorcunov <gorcunov@gmail.com>

ice_remove() chooses between the minimal FW recovery mode teardown and
the full teardown by reading GL_MNG_FWSM back from the device.
ice_is_recovery_mode() is a plain
rd32(hw, GL_MNG_FWSM) & ICE_FW_MODE_REC_M (BIT(1)), and MMIO reads to an
adapter that has left the PCIe bus return all-ones, so 0xFFFFFFFF reads
as recovery mode for an adapter that was probed, and fully initialised,
in normal mode.

ice_remove() then returns without running ice_unload() or
ice_vsi_release_all().  devres_release_all() frees the devm-allocated
ice_vsi and its Rx ring array right afterwards, and the surviving PTP
kworker writes through them:

  general protection fault, probably for non-canonical address 0x...
  CPU: 1 PID: 1032 Comm: ice-ptp-0000:20
  RIP: 0010:ice_ptp_update_cached_phctime+0xb3/0x130 [ice]
  Call Trace:
   ice_ptp_periodic_work+0x26/0x100 [ice]
   kthread_worker_fn+0xa5/0x230
   kthread+0xdd/0x100

Seen on a 5.14 based kernel after pciehp reported a presence/link
change on an E810-XXV that had stopped answering MMIO reads.  In the
dump the faulting store was vsi->rx_rings[j]->cached_phctime, with the
ring array on the SLUB free list and the entry the loop reached holding
the obfuscated free pointer.  pf->state had ICE_SERVICE_DIS set but not
ICE_DOWN, pf->ptp.state was still ICE_PTP_READY with a live kworker,
vsi->state still had ICE_VSI_NETDEV_REGISTERED set with ICE_VSI_DOWN
clear, and the irdma auxiliary device was still bound; the full
teardown had not run.  The devm-managed IRQs had also been freed with
their affinity notifiers still registered, giving a WARN storm from
free_irq(), and MSI-X was torn down while irdma still held its AEQ and
CEQ interrupts.

Record in pf->state whether the adapter was probed in recovery mode and
test that in ice_remove(), so the teardown always matches the setup.
ice_ptp_release() then cancels and destroys the PTP kworker before
ice_vsi_release_all() frees the rings.  An adapter probed in recovery
mode is unaffected; the only behaviour change is that a normally probed
adapter now takes the full teardown even when the device has stopped
responding, as it did before 1de25c6b984d.

Found in a crash dump; the change was not tested on hardware.

Fixes: 1de25c6b984d ("ice: support FW Recovery Mode")
Cc: stable@vger.kernel.org
Signed-off-by: Cyrill Gorcunov <gorcunov@gmail.com>
Signed-off-by: Vaibhav Nagare <vnagare@redhat.com>
---

Repost of
  https://lore.kernel.org/all/20260522142517.498632593@gmail.com/
which received no review. Subject and changelog rewritten around a
production crash dump; Fixes and Cc: stable added.

 drivers/net/ethernet/intel/ice/ice.h      | 1 +
 drivers/net/ethernet/intel/ice/ice_main.c | 7 ++++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 743463235348..7464bf809a0f 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -309,6 +309,7 @@ enum ice_pf_state {
 	ICE_PHY_INIT_COMPLETE,
 	ICE_FD_VF_FLUSH_CTX,		/* set at FD Rx IRQ or timeout */
 	ICE_AUX_ERR_PENDING,
+	ICE_FW_RECOVERY_MODE,		/* probed in FW recovery mode */
 	ICE_STATE_NBITS		/* must be last */
 };
 
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 4124a18e979b..0447718a9bc3 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5087,6 +5087,8 @@ static int ice_probe_recovery_mode(struct ice_pf *pf)
 
 	dev_err(dev, "Firmware recovery mode detected. Limiting functionality. Refer to the Intel(R) Ethernet Adapters and Devices User Guide for details on firmware recovery mode\n");
 
+	set_bit(ICE_FW_RECOVERY_MODE, pf->state);
+
 	INIT_HLIST_HEAD(&pf->aq_wait_list);
 	spin_lock_init(&pf->aq_wait_lock);
 	init_waitqueue_head(&pf->aq_wait_queue);
@@ -5332,7 +5334,10 @@ static void ice_remove(struct pci_dev *pdev)
 		msleep(100);
 	}
 
-	if (ice_is_recovery_mode(&pf->hw)) {
+	/* An unresponsive device reads back all-ones, which looks exactly
+	 * like the FW recovery-mode bit; use the state recorded at probe.
+	 */
+	if (test_bit(ICE_FW_RECOVERY_MODE, pf->state)) {
 		ice_service_task_shutdown(pf);
 		scoped_guard(devl, priv_to_devlink(pf)) {
 			ice_deinit_devlink(pf);
-- 
2.56.0

