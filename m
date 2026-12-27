Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760EB606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 14:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lrXJ6AmJ;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFAPjnHA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49CB4605CF;
	Mon, 28 Dec 2026 14:16:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0ME8XjhRy0z; Mon, 28 Dec 2026 14:16:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A1B5760627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798467388;
	b=lIMgamOWuQ/rFlxYA0UDtWGoQ04ybdBmcDA0AxvJOC5pE4tsQmZkPbjlr/Z1tfJevqhm
	 4oCHXamIbOIir2glW9SH5qQnFSrGZ+KRTn0dvzuIvDUvsKuCftWFcTdbZ7CmqBiVgUEga
	 ijnu4nf9Wq9EkSX0EQHu6fWWG2X1yLjskW+5xvCPZ3pIASawL9SrJbhCV+M3QwOYo5cyW
	 HrpyO3lqL8u2TSnOftZqhnTLaseuzeIiz5Z5A9htTy8pgt+8WS9YDasdxTj+GRoxJVI8W
	 OBdo2QuEbVWL+UJ9a8xf/NS1FtvFIJoHnI/eDhx/7V/f/vTJEopNgea8KvKfVzI4zrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=03XGI7xyfhXe4cH1i+MTnx0mIaPmt9yItzJNPhM23XA=;
	b=WbZP0VDdHAxzT8SFHizt2T3FoAGOG4ZHAOOgJBgJk4JBmVEGm02X1AC6kvYH6/qTrc6L
	 WDuCIox20SxsRyp3HIcnYawuILP2yxlUo0uk5XO6cnHY94VJDas5ref13Qu79BPzikPnz
	 vWgy6EkNGGr3WQmQqc0wIhUdcOtsCdD5zu8PAD3TgqNVn/QKkJpHlJ2qzCgsqL4qmruZg
	 MejxAgvobGnSSBf0onrKgCXf9FUT5NrgEoVVSjsGF57nlDwwBHIEPwYZRlej6kejIfDnA
	 B8ly5zzQAb05ulMFAetupl7WpnIooac6EId84j8b6FjloDi3r4Op/LWiDx0w7Q4mvhw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798467388;
	bh=03XGI7xyfhXe4cH1i+MTnx0mIaPmt9yItzJNPhM23XA=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=lrXJ6AmJjxPA7Wa42b8cbLpvEfPU49JUfKaJxhOl3RLLdRh0G9Yr7k6VToIuLAZ3d
	 EC+4BCRA+o1xRq+rkiL2lBbowqDnvk6VT92JfF04o7TvggAoGIgdpM1bEsoGXUrnrQ
	 9E2tGXZpBVXNLdvmzvFVq4bcXEKhlzXzM1FNQ39RzoLo4Dfp+if1k87VA9BOfoNdMY
	 jwkMUVLII5nyoo2XP2D0Sgn9GXR/BRZnrhoYlD2HEEB7bROFvAD8E4Fkz3ND452GG+
	 ddDUaqAV3JjLoeyG2QR50PlMUD87pz2edNFvoO/XuziCyMCSNM+LrGdQ92+cINWNz2
	 /EZOEqehXw24A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1B5760627;
	Mon, 28 Dec 2026 14:16:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 780A1345
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 14:50:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7373580780
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 14:50:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tq2_t7O7V5n9 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 14:50:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BF91B80790
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+proshkapro25.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IFAPjnHA
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BF91B80790
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 14:50:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A28EE4092F;
 Sun, 27 Dec 2026 14:50:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 10C941F000D9;
 Sun, 27 Dec 2026 14:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798383007;
 bh=03XGI7xyfhXe4cH1i+MTnx0mIaPmt9yItzJNPhM23XA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=IFAPjnHAS60CMQxIQ29lk3wsnLJYYjRLDf6W5c+Cg3hww4H3hhM3zuGIxBBVRvPDX
 VuK6Rcd0BOoWeTNkuFcdzFwElKCBY3VRtgn55Cb52m13xcyFp+zcX2ZLBEbTdWiPEc
 YIRLZj+/vBH3xlIsWIoeIriIvrgYo9v0yHiNYdu/7dqCGpJCH6LxINUcBB4depn1ot
 OGIORoFsNxrq3oOFtuhFhLgOX21KXb/Cma26DD2iDZC8DTmRJoBY4djLWNK9/ONXjU
 2x3SKTYTE5VBlrtOSyXkkaIWKzp3gaZdWUj9Ai24fYoIcor3wX55dNlomMAG9bjLVW
 diVuHB9DkB8bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 998F3580DB;
 Sun, 27 Dec 2026 14:50:06 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 17:49:34 +0300
Subject: [PATCH iwl-next] i40e: Hoist synchronize_rcu() out of queue
 cleanup loop in i40e_down()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-perf-i40e-hoist-synchronize-rcu-v1-1-4ecc1f8ec2ff@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCMBAAv1L27EKaiqJfEQ9J3JgVScpuqtXSv
 xv1OAzMLKAkTArHbgGhByuX3KDfdBCSy1dCvjQGa+yut3aPI0lE3hrCVFgr6iuHJCXzm1DChOb
 gvaPBxTAYaJVRKPL8O5yAn3fMNFc4/41O/kahfgewrh/5+TuOjQAAAA==
X-Change-ID: 20261227-perf-i40e-hoist-synchronize-rcu-09bbae3afc30
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383006; l=2804;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=HyzbFAxo5bHfVsti/nCPw0GD2YPBL/fuX9MtUpkaniQ=;
 b=quXrJhJWLGIVvfejjrBmxQ9wBQ84p68wDSC7hcc6Ss7Je5a+XXOvsuXMY1yMSMFJFALMdr20s
 wi7JU28xH66BXMyfyAsvHXNIGi1T4gbCzRleDZthOsjksmx9xXWZGLH
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 14:16:27 +0000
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
Reply-To: proshkapro25@gmail.com
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Egor Demkin <proshkapro25@gmail.com>

In i40e_down(), synchronize_rcu() is called inside the per-queue cleanup
loop `for (i = 0; i < vsi->num_queue_pairs; i++)` whenever XDP is
enabled on the VSI.

On systems with many queue pairs (e.g., 64+ queues on multi-core
servers), this executes vsi->num_queue_pairs sequential RCU grace
periods instead of one, causing multi-second stalls (often while
holding RTNL) during interface teardown, reset, or reconfiguration.

All callers of i40e_down() already set __I40E_VSI_DOWN or
__I40E_CONFIG_BUSY prior to calling i40e_down(), and both
i40e_xdp_xmit() and i40e_xsk_wakeup() check those flags before
accessing any XDP ring. Waiting for a single RCU grace period before the
loop is therefore sufficient to ensure all in-progress ndo_xdp_xmit()
and ndo_xsk_wakeup() calls across all queues have completed before any
XDP ring is cleaned.

Fixes: 59eb2a884f53 ("i40e: fix XDP_REDIRECT/XDP xmit ring cleanup race")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Detected via a Python static scan for synchronize_rcu() calls inside
  loops, followed by AI-assisted caller review and patch drafting
  (Gemini), against commit a79543c10b20.
- Compile-tested on x86_64 with `make W=1 drivers/net/ethernet/intel/i40e/i40e_main.o`
  (0 warnings), checked with `scripts/checkpatch.pl --strict` (0 issues),
  and verified via `llvm-objdump -dr` that synchronize_rcu() is called
  once before the ring-cleanup loop.
- Not runtime-tested on i40e hardware.
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index c8337bef5..4adc99794 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -7611,15 +7611,16 @@ void i40e_down(struct i40e_vsi *vsi)
 		i40e_force_link_state(vsi->back, false);
 	i40e_napi_disable_all(vsi);
 
+	/* Make sure that in-progress ndo_xdp_xmit and
+	 * ndo_xsk_wakeup calls are completed.
+	 */
+	if (i40e_enabled_xdp_vsi(vsi))
+		synchronize_rcu();
+
 	for (i = 0; i < vsi->num_queue_pairs; i++) {
 		i40e_clean_tx_ring(vsi->tx_rings[i]);
-		if (i40e_enabled_xdp_vsi(vsi)) {
-			/* Make sure that in-progress ndo_xdp_xmit and
-			 * ndo_xsk_wakeup calls are completed.
-			 */
-			synchronize_rcu();
+		if (i40e_enabled_xdp_vsi(vsi))
 			i40e_clean_tx_ring(vsi->xdp_rings[i]);
-		}
 		i40e_clean_rx_ring(vsi->rx_rings[i]);
 	}
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-perf-i40e-hoist-synchronize-rcu-09bbae3afc30

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


