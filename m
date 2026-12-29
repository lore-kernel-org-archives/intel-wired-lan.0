Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E354B606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 00:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cK0xRh9K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZmOFeoR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBE84605C9;
	Wed, 30 Dec 2026 00:58:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZtnhBJqEF6zP; Wed, 30 Dec 2026 00:58:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2090D6067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798592290;
	b=QEHz+MWqwKrsAJLTp42ik6eQp5coIBdisEVzOYCXjOsu2ffid21DTCwU/IZ/gAYEpTqZ
	 BnBc47qrz/THeZlKoI2+u9x0fuDxDNd4kR28ywxctO0/ZEYYuApl5QHLrSkcVp+h8dYp8
	 NlecF1qtKeeqp8CnauHeMVbkb07UQ3g+OLrXP3uZeHIRc0VMgZSAZVpUPD/N/kKIA1D23
	 qRYmWtSaxTz8TvI7zF7vx1TGjlm9Hdb7cpNLOGVJTGLi4a375vILH/RrWn5EhF8mD21sL
	 K0SFrw9R+msypPBHKGX9GN2p/GyUDHwZd2KHZnKcpSlm6og5pkg5WM5p5wKAlm5i44Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798592290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0dC7cqNq/HceO2UQH1oIb3+D+pg+3su7Lyclkgk00Vc=;
	b=UgX9nd3wxqDe6X9HGVx5RClm8sgARRpPP00dsF5h2027rexCZ7IBTTJSNIRHjequoXxF
	 m7FFV5J9jXzm/x6+lbdd40IA9iBHohujKV+xVqPpV+R30nznxtqsOv3VnxrI78ecJ9RjY
	 dXunq29yMB/WL8XrhAw1kUgySYzp2Qe9eREULdIZRc32imNMrOjkGU8xSR049O6wQx4tA
	 GrdvY/SgD6fqyoU6T+oMWUsWOWoyY2WcKoUFdsgl7BHZjX9rKTY4y7lKSWnsqvy0Cgwej
	 lwW5yV2qAMCll7Xelpvx9/9UXHk+FhylJHj5w2/AZ+wQuE/g9pmpM8zcwEkaAD9R9nA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798592290;
	bh=0dC7cqNq/HceO2UQH1oIb3+D+pg+3su7Lyclkgk00Vc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cK0xRh9KzwUNiJ5LT7XW+efxbbPU5m8EwDCQN4NTXrtRqna/Wr7tJaEiDIwIQfkz/
	 vr092gOsoKvfu6X8XW11mhXzEuTqRXcNqvZCScVYtt0MVHO+c2Iq+rOkPtbGsjkxM/
	 aNM5Mkc62A0eOHhPbgoneyQzvDCWkI+jzo8d/MQkAQMQVg4eFHV1hCD7I0VGFIHN43
	 qdfCCwF2yNwO7MkzMt+2rlOZJ2UU07KGLWFVYT07o+aC7rdJcUy3j6QFQK9D4VgLNq
	 rwz2yR1AjwmYUouW51xcZtpqoAS3tYv4iWUaCcWH2E0/9WjyO3cgZm6EbA5Dm6Nqaf
	 1CS2sa6x/KqBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2090D6067D;
	Wed, 30 Dec 2026 00:58:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 347CBB6A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:06:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1A680401CD
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:06:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tnf0WoAJhNiB for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 18:06:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 24C27400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AZmOFeoR
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 24C27400BC
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:06:00 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso15399975e9.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798567559; x=1799172359; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0dC7cqNq/HceO2UQH1oIb3+D+pg+3su7Lyclkgk00Vc=;
 b=AZmOFeoRX7Gz1Y7JTsbGjpmnXaw6ddVREvuVhootUgpHKFQjrVp5BMxRg77lfHZqou
 XHowJwlrJ1KBEOveltbxV5X663yf4OT4tQZZ0Jy2CwyTGhyWXdbwA20RjSs6eUBIhRd8
 RMUAEy5JSNWhoNNY4C1MAfQP/n1yfMVC7heRgn07hsjxXOPsDX988LHGA2ldwR6ssHVg
 s7EyL3Sc3YUS8IgOxoPue/LYmlEn/sQ3iM5euXDeSMMYI/8r/ichjFtalj/tuPrVCO1d
 AiGJ9J8c88A5Nl1QMuOuAXek9aWAI4tn7mO7efCH2Km157Ic0R9pBv5da5HB4C18A7/n
 Tmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798567559; x=1799172359;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0dC7cqNq/HceO2UQH1oIb3+D+pg+3su7Lyclkgk00Vc=;
 b=lIJlKFA1PKpOM7DHAOsicaCVj4drCvhr2IhTNe6nWXIv2dsYdCdbjkqG7lAX9pWIBE
 /6TZppxFj23pyHxMUP/0NFDyhI1qGY6Nt9NEeAjoaqeofnTu44T8/KABIs2+7l62jTsD
 szpmghrxYrUlMvFtBOmcfO9iiogwefSb0q2/g9s9f0meWK+PFwapcMmZlbHajYT7XOZf
 riwAGjIymccY7HEJW79U7YXlWS5eQD8WSx+IdoweBC16pBL8r5ziM1OqA7eiQDP+5VbH
 bNKY7Hg/V6vKeT7O2yCDwdpsRxz33AFiRrQqoEzO+BBjIJ7FTolWnXYLuRiHKxX6hZPv
 nJIg==
X-Forwarded-Encrypted: i=1;
 AL+hErHsexfn/5Pcr+Cj5x2mtFMIaKICvpx3EVSove2wLgxNAUuA6wa/zUtCA0UhMi7TyGHa6rn5ozyvS69i1WZIgtw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHpvz6GBjwAzw9jMgn3FvwZoMIkdd3j1WrAqocekT5gz2MPzbLW
 ZQILl6LfWh5ulmPw+3KfddN1EmD0HrXZ9XhzkqTFG87+zgDXcvN3S2V4
X-Gm-Gg: AZFdTZdcoKBfKtsRYNuN9gqzmzCoFGblTiW/JuDBAo80Do0yg/5ulZL9a3oG0joJxq7
 l6uXgI1dD1hCQrB76Gynmsgxz4IYkwSvhhbloGLuEHaeWNPwTwxLKDXCRUR+7AsrZOmCJz9V+c0
 QUIyjAAE1RrudYrIpWSEmXAsLnIyqIt5TDvbSeUU68TTT6k639lcFDNwDDVpd4DKzWRRiW7tIeR
 8cloeGZpXHYBQ27ic/lE9a9EuqiXLOEoA4Je3dmTYrAaEMHzAIA2Y/IjwGz2ak7fHsV1oHxjGNd
 oJxGNynUJeZbUv2ilzorfVYZVa7A7qWCDZpYDp+yO53YxGTwFCWLLnOYJ1gNsbxK0PyXU/1SjGh
 V8X8hyVBc2030XSFVOPn8qekrGJzLXQ+RBx9sj6Plxbz9BF7FZ95dQRGI9C7TmOCFkygolP7eri
 y5/PHKU1V9GQLjeMnVoCGK73yvf8jQgYtTlYxo4Ceap6femt0cNM1vS6RKBggAEPIkYnHfoX4/e
 k1w4y2LPCeE8sTTiIClC2o8H3oI+8QqPLRp70llwTrNiP/uK0NxtTwqhpXGCLTIxudHBUEydL8a
 l403AKt5+bq0k2oDljEyCY5BRvnIRbDr9wANTTXa7W8YT1JV
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id
 5b1f17b1804b1-4bdcf896c32mr376079745e9.12.1798567558874; 
 Tue, 29 Dec 2026 10:05:58 -0800 (PST)
Received: from metepc ([46.197.184.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm815619485e9.4.2026.12.29.10.05.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:05:58 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net 1/2] i40e: only enable and disable queues owned by the
 VF
Date: Tue, 29 Dec 2026 20:58:25 +0300
Message-ID: <20261229180318.585680-4-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229180318.585680-2-omermetekaya0@gmail.com>
References: <20261229180318.585680-2-omermetekaya0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 00:58:08 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The queue bitmaps in VIRTCHNL_OP_ENABLE_QUEUES and
VIRTCHNL_OP_DISABLE_QUEUES may have any of the first I40E_MAX_VF_QUEUES
(16) bits set, but a VF gets 4 queues by default. The queue number is
added to vsi->base_queue without a limit, so a VF can start or stop
queues that belong to other VSIs, for example to its neighbour VFs.

Limit the walk to the queues allocated to the VSI. With ADq enabled the
other channel VSIs were only covered because of this overrun, so stop
their rings explicitly, like i40e_vc_enable_queues_msg() starts them.

Found by Sashiko during a source review. Compile tested only.

Fixes: d0fda04d7e31 ("i40e/i40evf: take into account queue map from vf when handling queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: two VFs, send DISABLE_QUEUES with bitmap 0xffff from one, traffic of the other must not stop.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index f0c896df3152..dc71f11f795a 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -2549,11 +2549,12 @@ static int i40e_vc_config_irq_map_msg(struct i40e_vf *vf, u8 *msg)
 static int i40e_ctrl_vf_tx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 				 bool enable)
 {
+	u16 num_q = min(vsi->alloc_queue_pairs, I40E_MAX_VF_QUEUES);
 	struct i40e_pf *pf = vsi->back;
 	int ret = 0;
 	u16 q_id;
 
-	for_each_set_bit(q_id, &q_map, I40E_MAX_VF_QUEUES) {
+	for_each_set_bit(q_id, &q_map, num_q) {
 		ret = i40e_control_wait_tx_q(vsi->seid, pf,
 					     vsi->base_queue + q_id,
 					     false /*is xdp*/, enable);
@@ -2572,11 +2573,12 @@ static int i40e_ctrl_vf_tx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 static int i40e_ctrl_vf_rx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 				 bool enable)
 {
+	u16 num_q = min(vsi->alloc_queue_pairs, I40E_MAX_VF_QUEUES);
 	struct i40e_pf *pf = vsi->back;
 	int ret = 0;
 	u16 q_id;
 
-	for_each_set_bit(q_id, &q_map, I40E_MAX_VF_QUEUES) {
+	for_each_set_bit(q_id, &q_map, num_q) {
 		ret = i40e_control_wait_rx_q(pf, vsi->base_queue + q_id,
 					     enable);
 		if (ret)
@@ -2680,6 +2682,7 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 	    (struct virtchnl_queue_select *)msg;
 	struct i40e_pf *pf = vf->pf;
 	int aq_ret = 0;
+	int i;
 
 	if (!i40e_sync_vf_state(vf, I40E_VF_STATE_ACTIVE)) {
 		aq_ret = -EINVAL;
@@ -2707,6 +2710,13 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 		aq_ret = -EIO;
 		goto error_param;
 	}
+
+	if (vf->adq_enabled) {
+		/* zero belongs to LAN VSI */
+		for (i = 1; i < vf->num_tc; i++)
+			i40e_vsi_stop_rings(pf->vsi[vf->ch[i].vsi_idx]);
+	}
+
 error_param:
 	/* send the response to the VF */
 	return i40e_vc_send_resp_to_vf(vf, VIRTCHNL_OP_DISABLE_QUEUES,
-- 
2.43.0

