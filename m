Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA41606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 17:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fjv3PbfW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU9F8t4r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE012607D5;
	Wed,  2 Dec 2026 17:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X9zd3Q1b3XnH; Wed,  2 Dec 2026 17:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 26A83607EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796233999;
	b=Hmn0HkMsJS/Les+XVtKpFCciJ7AelZdBXdjDxXKYnILEW7clpwsJ0GncFZXgTKKO1+u8
	 5eUZDsQjNNOBnGFf/7416zgKup6SeJNO1me1ZTB2Vl74ujc4bRWIpri60MNsMUXJmJzIY
	 T/e24+o9VXZoep3w8sU7S+Kgck9boFgLWXkPBDqoV0vrYFzvNc9OZkNQYwl27a0Exk9jJ
	 uifJPVx4/vndqnB0Xva1hYXSFoUCaXUKhK/zzoKxqzcHHtaqs+UBCSS3D9W01LlX6dF4b
	 vwR6LFOmWYoQfoZegfAtlDP0PIjVQZFxwxmUgc2MvKQ/MNEtAZoALMscH9TnL6i11Hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Wg0rd2VhPSVMHRjIxrxqsNMm5dSuJFOqYJ5FKo005Y4=;
	b=nBaeGUekHqjqERekdoSUDh2KiCAsogq3P180zaPZ8HmsodekIFPHtXC+IYLMQayIUAv5
	 rlB+qYE3FxKu9YnrZN5Ibj6LIps1WXJ8YHB+KtvcDdKgfJ3fPLOjQGaiY7Hm7VJAe5G1h
	 7TfPJNsZ6A5lkoroAr7kQgDWryKQeV4/5qOxTq+Ql1VwxXrTRG2Ps0jbt5SccFi4Z12fT
	 ZE1k/cItQoich4L26S+m6dt6o/B6ljxFpdkffDdQnwGe84RAx2Z6fMpXCG3vv4Q9rgGIL
	 bM5LmBvWt5C9vsdpy/Y2pwmrKVL8Sbf1xSrBnA/FMivQnWxVAZemnAgp2raNqXzWTbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796233999;
	bh=Wg0rd2VhPSVMHRjIxrxqsNMm5dSuJFOqYJ5FKo005Y4=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=fjv3PbfW9uVJjgYUDsQFNFDuv5jRnRwMLYle//7PKdw7rABOIpZP/69zJnBiccfl+
	 oxETCB/v8FNrTCY+ilhud4oEZPlaW+MMPEfz0XSn7GDIO46xdNkjMpUguTOLqr2g6N
	 ckkbhguWVlDBPTS4B6P4ht6a1u6n9Ezy7eaiXlnScdLsONH/4Nzyh6MvC1/K5EimOl
	 o1JjQtw7wwa4mfD5gMFwpIA9HCBCLsKVLfAss+a8KjEcVimIjuSoZRcO6nkZX9Xk1r
	 eGZ5YEQ2GxKNagomBBemXsjOOs77l6EEyLreh7+J01XKDzBiqIM44ktLulmXlHtgrD
	 qeriSHjnWMjFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 26A83607EA;
	Wed,  2 Dec 2026 17:53:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 67F5C2E4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 17:50:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59DFB8109A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 17:50:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nkk-m4iYPOnW for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 17:50:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB30D81092
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+matt.boondocker.io@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gU9F8t4r
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DB30D81092
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 17:50:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 737EA611B1;
 Wed,  2 Dec 2026 17:50:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1E40E1F000C1;
 Wed,  2 Dec 2026 17:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796233811;
 bh=Wg0rd2VhPSVMHRjIxrxqsNMm5dSuJFOqYJ5FKo005Y4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=gU9F8t4r5MhilpLV1enA8RlzLk0GeMbGU2MxxxM/eMLAp09ROimmqwOPWj3RCLTLH
 dOl2Ji8NWevubRWp0zWlTv6Y6KLhJXl/V/+WI4c7EzUFmabK1YTG2fyWzuY+937iWR
 9o4xSG+zgVIM+aX4Db4MSRWdbMVIoGY9gcPYuJmut/urG3IZ/v4czfG3xObl+SZLIG
 6GNWj+dflY2WqV93wojlBPwQk1RCq7sq6NpwEenpVJ60+4qPMvIb3P2z5njG+fO0Vp
 5/u09RH+16Y7q8Sui6DAhgzVGI+10ImyE+09cBS+NuLKsf84tWHE9fLO6eufq+0RdV
 PoNxcFpq55t5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9D1404F599;
 Wed,  2 Dec 2026 17:50:08 +0000 (UTC)
From: Matt Thompson via B4 Relay <devnull+matt.boondocker.io@kernel.org>
Date: Wed, 02 Dec 2026 10:49:52 -0700
Subject: [PATCH net] i40e: stop XSK queue pairs in VSI shutdown order
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-b4-i40e-xsk-queue-order-v1-1-737cfb5a0146@boondocker.io>
X-B4-Tracking: v=1; b=H4sIAD9aEGsC/yWMSwrCQBAFrxJ6bUNPJyh4FXGRz0tshYn2ZCQQc
 ndH3TyoB1UbJbgh0bnayPG2ZHMsEA4V9bc2TmAbCpOKHkMZ7hq2RsBrevArI4NnH+AsQWrRWuX
 UKhX76Rht/ZUvFLHQ9X+m3N3RL98m7fsHpgVxOYAAAAA=
X-Change-ID: 20261202-b4-i40e-xsk-queue-order-0103023207a2
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, stable@vger.kernel.org, 
 Matt Thompson <matt@boondocker.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233808; l=4269;
 i=matt@boondocker.io; s=i40e-20261202; h=from:subject:message-id;
 bh=x39om+vSQa5UTOxVbbjVixvynAsLEYuwxaKcp/OjX0E=;
 b=2B/zyRtbPyVFl2fZD9/2LnESCbO9x/g5kgFY646S831fPnLA6X0vlSC3dU0WM4cbadbH01yQ7
 cLROVxzn+7NCuFofpgQmXIedkZdGFlg8u7MFt+jxeLBfV7hLK73sNPo
X-Developer-Key: i=matt@boondocker.io; a=ed25519;
 pk=l4B2XzLnJy69e+DD6+nU7pT3mKYQM4G28KIhAt5IOyA=
X-Endpoint-Received: by B4 Relay for matt@boondocker.io/i40e-20261202 with
 auth_id=1723
X-Original-From: Matt Thompson <matt@boondocker.io>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 17:53:18 +0000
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
Reply-To: matt@boondocker.io
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Thompson <matt@boondocker.io>

An AF_XDP zero-copy pool transition on an active X710 can time out
disabling the regular Tx ring. With 12 combined queues and simultaneous
2048-frame bursts on queues 0 and 11, the original driver reported
"VSI seid 390 Tx ring 11 disable timeout" on the first bind cycle and
networking stopped responding.

The queue-pair path disables Tx before Rx. The whole-VSI shutdown path
first announces the Tx disable to firmware, disables Rx, waits for the
Rx disable erratum, and then disables both regular and XDP Tx queues.
Use that sequence for a single queue pair as well. Bring Rx up before
Tx on enable, matching the whole-VSI start path.

On the same X710, the order-only change completed 100 high-volume
AF_XDP setup/teardown cycles at 12 queues without a queue timeout.

Fixes: 123cecd427b6 ("i40e: added queue pair disable/enable functions")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Thompson <matt@boondocker.io>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 79 ++++++++++++++++-------------
 1 file changed, 45 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..d93023dde 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -13408,46 +13408,57 @@ static int i40e_queue_pair_toggle_rings(struct i40e_vsi *vsi, int queue_pair,
 					bool enable)
 {
 	struct i40e_pf *pf = vsi->back;
-	int pf_q, ret = 0;
+	int pf_q = vsi->base_queue + queue_pair;
+	int xdp_q = pf_q + vsi->alloc_queue_pairs;
+	bool has_xdp = i40e_enabled_xdp_vsi(vsi);
+	int ret;
 
-	pf_q = vsi->base_queue + queue_pair;
-	ret = i40e_control_wait_tx_q(vsi->seid, pf, pf_q,
-				     false /*is xdp*/, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d Tx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
-		return ret;
-	}
+	if (!enable) {
+		/* Use the same firmware transition as i40e_vsi_stop_rings().
+		 * Both TX queues must be announced before RX is stopped.
+		 */
+		i40e_pre_tx_queue_cfg(&pf->hw, pf_q, false);
+		if (has_xdp)
+			i40e_pre_tx_queue_cfg(&pf->hw, xdp_q, false);
+		i40e_control_rx_q(pf, pf_q, false);
+		msleep(I40E_DISABLE_TX_GAP_MSEC);
+		wr32(&pf->hw, I40E_QTX_ENA(pf_q), 0);
+		if (has_xdp)
+			wr32(&pf->hw, I40E_QTX_ENA(xdp_q), 0);
 
-	i40e_control_rx_q(pf, pf_q, enable);
-	ret = i40e_pf_rxq_wait(pf, pf_q, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d Rx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
+		ret = i40e_pf_txq_wait(pf, pf_q, false);
+		if (ret) {
+			dev_info(&pf->pdev->dev,
+				 "VSI seid %d Tx ring %d disable timeout\n",
+				 vsi->seid, pf_q);
+			return ret;
+		}
+		if (has_xdp) {
+			ret = i40e_pf_txq_wait(pf, xdp_q, false);
+			if (ret) {
+				dev_info(&pf->pdev->dev,
+					 "VSI seid %d XDP Tx ring %d disable timeout\n",
+					 vsi->seid, xdp_q);
+				return ret;
+			}
+		}
+		ret = i40e_pf_rxq_wait(pf, pf_q, false);
+		if (ret)
+			dev_info(&pf->pdev->dev,
+				 "VSI seid %d Rx ring %d disable timeout\n",
+				 vsi->seid, pf_q);
 		return ret;
 	}
 
-	/* Due to HW errata, on Rx disable only, the register can
-	 * indicate done before it really is. Needs 50ms to be sure
-	 */
-	if (!enable)
-		mdelay(50);
-
-	if (!i40e_enabled_xdp_vsi(vsi))
+	/* The whole-VSI enable path brings RX up before TX. */
+	i40e_control_rx_q(pf, pf_q, true);
+	ret = i40e_pf_rxq_wait(pf, pf_q, true);
+	if (ret)
 		return ret;
-
-	ret = i40e_control_wait_tx_q(vsi->seid, pf,
-				     pf_q + vsi->alloc_queue_pairs,
-				     true /*is xdp*/, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d XDP Tx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
-	}
-
-	return ret;
+	ret = i40e_control_wait_tx_q(vsi->seid, pf, pf_q, false, true);
+	if (ret || !has_xdp)
+		return ret;
+	return i40e_control_wait_tx_q(vsi->seid, pf, xdp_q, true, true);
 }
 
 /**

---
base-commit: c1c39137dcc3134010566ff29a81c93124efa539
change-id: 20261202-b4-i40e-xsk-queue-order-0103023207a2

Best regards,
--  
Matt Thompson <matt@boondocker.io>


