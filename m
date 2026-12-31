Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF42606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pOsLbyO7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrI9nbYI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2130380887;
	Sat,  2 Jan 2027 14:11:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PQHad_u7jjBN; Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 36AE980A76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899114;
	b=YmDtRKehRmOccTKhRHswZ/lzVhf3i5tCBvUypfPaQUmyKA7iwyCQP4incah44zeQNog9
	 DaInjiCV5Ki9sd4R12+x3Fjwvpt8OaiRP8UxMVXhz28W0070rqEKKLoMw+54YjIkFMLhR
	 XVxr/gQz9bxckJqU+ofENPRfjj/myriq8kWiFjGS8s00I9maN+xI93QgjHTTbeiRIPBKw
	 MYLXUYJiebEQhHSZDlOqLjmL8HmiN4vS6A3hftkqYL/JG3L2WX7jj7v7xm4GYvgibV8wb
	 tTOLUdW8cBBjKTTurHqM5DDxxo6nuek7GqbuAYdHMUub/NDxx4QxbBKasd9cbk3pMhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=R2K05qhOPmCxuSgt1iNT+aY7INk78F40yPCXZw0KO10=;
	b=lZT/nBdpTaA0UEplKArylLOkojtKHPg+Mql1qoQgXP4XQ6uijqSvdLDb4lTSh2E0QpD1
	 rOvmZ+KGzj4jhWCSTsAaqRPkiNS/jvoyRjXSd+hVWeM//Xo75TnG5wyt3O8f8966A3dMm
	 1o13t5rOvPfBAm1RazztX9Go/XIgjeEcUwASkyZRVMjQoy7jLXQoOR7R8EDpVZ9tTf0w3
	 QP9faxurRDo0nH//L9PidRH0rGKFMeOTJVJNjjhlYC6IbKpwjEA/1QaNQJXtysEAbVgOE
	 C56PL6Ygtp1UETJyYjZA59g7hwiP7ikt9+f4r8PUIcx+x/A01pQDJHsm61ANgdSDd9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrI9nbYI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899114;
	bh=R2K05qhOPmCxuSgt1iNT+aY7INk78F40yPCXZw0KO10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pOsLbyO7DgOTZ7U7a0kiaOj38Iqq2EI2SvHQ8rbh4092lmWO44eEKtJtTldWKWlES
	 0iyC6wTT905QKZDsHl2Gm3asiSTWxyCL1QUH6dCrOMcDoK73q8GW6lGYr4I6w7L/I6
	 ZEQvedDi/YDtNc0fg1+UVymmKVddcwmBtXgjOIF9bSHx446jfUI538i81nBmGxzFE1
	 kPUzPFKrfcUxCPIlwB2J+AmMtnUe8p6l3aYxAd/Ubat349UZoIKd/tDmyPamCTukqn
	 7WfxaZISs9BwYp836fJWHLF4LwEzdc4Pi2P0JGWd360bvI3XkBoE3r9OI9Mur5fZXw
	 YMBbPHxSYS53w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36AE980A76;
	Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F3E83C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 10E8780BB4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NG85Z6x9Wpn8 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 14:13:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C3F5680BAD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lrI9nbYI
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C3F5680BAD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:25 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so3766422f8f.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 06:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798726403; x=1799331203; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=R2K05qhOPmCxuSgt1iNT+aY7INk78F40yPCXZw0KO10=;
 b=lrI9nbYIcAhW1A5mxwYql3zCns462j/2MF/A1VGIWFF9wiTkShYOd9uDFRd3VOhmYb
 0EFtBXiLGAQhc5qHkNXFHajNZhL4LoqQJArQTrKdBdm7N0NtxN5FEFeILFXPdkcT09aG
 f09P3Y5daRXZybhO4o1CX4QH6Jm2QEsHLv/rBkime62lIKJM1T4A1g6eudzzK3v3E0t5
 2VmNgSLYWSEDnk9u8g9+Ndbs8JfO8UrbkOPXs6vbONzJ5nHCQcf6GXGhnrucr+oaB1Id
 nphGlOoDxA+IukLPC4QntWBRDHcyEfqCr+52+qztbZHDOYxjWTLkVmHRxhUQXJvXIHV3
 KnIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726403; x=1799331203;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R2K05qhOPmCxuSgt1iNT+aY7INk78F40yPCXZw0KO10=;
 b=iHfxeRSn8pIGfgoP19iANauz1eRfr5XdD9c59CYYopBqE4IiEe2xIh7JVhafunjPZ1
 edkinj6h4jDCc9Jbeb66BTOhwbdlF7fSrA8gEspKFNUSt3aYFC0uo42xrskoWtsHnNPp
 s+qXJjEicJHBElVku78KYwAuMZXunai5SschSheWWeltcC3retaugBH7zyaG24aJqKxB
 pfDdptJc2BLSrbQSAdUSpPPlCAwJ+rq//F5T8C3pRQpg19nqfKRGfAiGkkB7RA1Vs6cs
 0QPhXpPR4gjGaCx3kUhu6ZKZXtf8kI4NeL2KFOTdeWhNzgBZtyxzf6gp5i5r9U/negu6
 W6dw==
X-Forwarded-Encrypted: i=1;
 AL+hErGohJralr77yPFbFBJmTG6HQGQCoebY3H21BIgKW4EUWy0ie2MTwtgKj0Gaa04O3HkkW17wqylnHH7DavXhsLE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGXIytugHengRbStdkDB5ZP0Z0draXvHG4+qHgjrUyVlVDsEzBN
 31zwVX3dSmlBSvA5iW4nVat5cY03T9vfXRJeU+eC/s1LLlmnXB4ssf0J
X-Gm-Gg: AZFdTZfw2IfzCRdQZh09mAU2nl1S+bCVtDKXxyihOSSRUJskctgZQvgv0ZSR7GJz0nK
 mrAAkdCRbleo2zA8g4m5Ya4zN+f3cPLfMGsFq23SR7WJJyCRIX4gh9oFGiYC83RTcOhZwSOFeaJ
 b9xEHp+IBiAy+7VE5J/dYcy4UaoHoSXVYSqUNdu3BQ/iIWF2p8n0B5F/jgapWb5eM2GoaKEBo3F
 +TOAk4xfn2Rm7Kp6AVxS0HBs+nXZYVHQoNKatuCHKw98vJ5kfYchfX5YOUqpGqxH9z8JligbdeU
 +slIjUL9RldYtf6M1xWtQRBenXURtegRy7ELmBG10BVIsUIE2CIuX7riX3gV9isJMc2VneJ3wtU
 o/iJEwYQZBDjIPucfG/ZicF8NoUWNm0Va1r6RUMlvxHgb6DRoq3OUDAQDwhvkC/hkwoCjSK9l9I
 EH7b6Ha+0bjID7/g4KXsVLoXIhZNcnWZFvqMhYEXPWbRi8uBQ1ZdPdsBjsbsxZTL4WDCKA6V54o
 cb3RfQFKQBa41l0lqagrT7yRV2mrOIM3/eq/ruQylmlt2F2qhuOOPuzg+S+waf/KHqTPpEkTEBt
 kDN3FMrkgzdQHtrUfEWkqBNCfkoL2TU=
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id
 ffacd0b85a97d-4f00def14f7mr49575746f8f.32.1798726403271; 
 Thu, 31 Dec 2026 06:13:23 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 06:13:22 -0800 (PST)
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
 Avinash Dayanand <avinash.dayanand@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 2/3] i40e: only enable and disable queues owned by
 the VF
Date: Thu, 31 Dec 2026 17:10:07 +0300
Message-ID: <20261231141228.366722-4-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231141228.366722-2-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The queue bitmaps in VIRTCHNL_OP_ENABLE_QUEUES and
VIRTCHNL_OP_DISABLE_QUEUES may have any of the first I40E_MAX_VF_QUEUES
(16) bits set, but a VF gets 4 queues by default. The queue number is
added to vsi->base_queue without a limit, so a VF can start or stop
queues that belong to other VSIs, for example to its neighbour VFs.

Reject bitmaps with queues that the VF does not own.

With ADq enabled the queues of the VF are spread over several VSIs. Split
the bitmaps by traffic class, like i40e_get_real_pf_qid() does, instead of
applying them to the first VSI only. When stopping, go on after an error
and report it, because the VF frees its rings after the reply.

Found by Sashiko. Compile tested only.

Fixes: d0fda04d7e31 ("i40e/i40evf: take into account queue map from vf when handling queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Return an error for queues out of range instead of ignoring them
- Split the bitmaps by traffic class for ADq instead of stopping all
  channel VSIs with i40e_vsi_stop_rings(), which ignored the bitmaps,
  could hit the main VSI of the PF, slept 50 ms per VSI and hid errors
v1: https://lore.kernel.org/netdev/20261229180318.585680-2-omermetekaya0@gmail.com/

 .../ethernet/intel/i40e/i40e_virtchnl_pf.c    | 108 ++++++++++++------
 1 file changed, 72 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index f0c896df31..2c17b29997 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -2585,17 +2585,81 @@ static int i40e_ctrl_vf_rx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 	return ret;
 }
 
+/**
+ * i40e_ctrl_vf_rings
+ * @vf: pointer to the VF info
+ * @vqs: virtchnl_queue_select structure with validated bitmaps
+ * @enable: start or stop the queues
+ *
+ * With ADq enabled the queues of a VF are spread over several VSIs, in the
+ * order of the traffic classes.
+ *
+ * Returns 0 if all selected queues changed state, negative on failure.
+ **/
+static int i40e_ctrl_vf_rings(struct i40e_vf *vf,
+			      struct virtchnl_queue_select *vqs, bool enable)
+{
+	unsigned long rx_map = vqs->rx_queues, tx_map = vqs->tx_queues;
+	int num_vsi = vf->adq_enabled ? vf->num_tc : 1;
+	struct i40e_pf *pf = vf->pf;
+	int i, ret = 0;
+
+	for (i = 0; i < num_vsi; i++) {
+		u16 idx = i ? vf->ch[i].vsi_idx : vf->lan_vsi_idx;
+		struct i40e_vsi *vsi = pf->vsi[idx];
+		unsigned long mask;
+		u16 num_q;
+
+		/* index zero is the main VSI of the PF */
+		if (!idx || !vsi)
+			return -ENODEV;
+
+		num_q = vf->adq_enabled ? vf->ch[i].num_qps :
+					  vsi->alloc_queue_pairs;
+		mask = BIT(num_q) - 1;
+
+		if (enable) {
+			if (i40e_ctrl_vf_rx_rings(vsi, rx_map & mask, true) ||
+			    i40e_ctrl_vf_tx_rings(vsi, tx_map & mask, true))
+				return -EIO;
+		} else {
+			/* the VF frees its rings, so try to stop them all */
+			if (i40e_ctrl_vf_tx_rings(vsi, tx_map & mask, false))
+				ret = -EIO;
+			if (i40e_ctrl_vf_rx_rings(vsi, rx_map & mask, false))
+				ret = -EIO;
+		}
+
+		rx_map >>= num_q;
+		tx_map >>= num_q;
+	}
+
+	return ret;
+}
+
 /**
  * i40e_vc_validate_vqs_bitmaps - validate Rx/Tx queue bitmaps from VIRTHCHNL
+ * @vf: pointer to the VF info
  * @vqs: virtchnl_queue_select structure containing bitmaps to validate
  *
  * Returns true if validation was successful, else false.
  */
-static bool i40e_vc_validate_vqs_bitmaps(struct virtchnl_queue_select *vqs)
+static bool i40e_vc_validate_vqs_bitmaps(struct i40e_vf *vf,
+					 struct virtchnl_queue_select *vqs)
 {
+	u16 num_q = 0;
+	int i;
+
+	if (vf->adq_enabled) {
+		for (i = 0; i < vf->num_tc; i++)
+			num_q += vf->ch[i].num_qps;
+	} else {
+		num_q = vf->pf->vsi[vf->lan_vsi_idx]->alloc_queue_pairs;
+	}
+
 	if ((!vqs->rx_queues && !vqs->tx_queues) ||
-	    vqs->rx_queues >= BIT(I40E_MAX_VF_QUEUES) ||
-	    vqs->tx_queues >= BIT(I40E_MAX_VF_QUEUES))
+	    vqs->rx_queues >= BIT(num_q) ||
+	    vqs->tx_queues >= BIT(num_q))
 		return false;
 
 	return true;
@@ -2614,7 +2678,6 @@ static int i40e_vc_enable_queues_msg(struct i40e_vf *vf, u8 *msg)
 	    (struct virtchnl_queue_select *)msg;
 	struct i40e_pf *pf = vf->pf;
 	int aq_ret = 0;
-	int i;
 
 	if (vf->is_disabled_from_host) {
 		aq_ret = -EPERM;
@@ -2634,31 +2697,13 @@ static int i40e_vc_enable_queues_msg(struct i40e_vf *vf, u8 *msg)
 		goto error_param;
 	}
 
-	if (!i40e_vc_validate_vqs_bitmaps(vqs)) {
+	if (!i40e_vc_validate_vqs_bitmaps(vf, vqs)) {
 		aq_ret = -EINVAL;
 		goto error_param;
 	}
 
-	/* Use the queue bit map sent by the VF */
-	if (i40e_ctrl_vf_rx_rings(pf->vsi[vf->lan_vsi_idx], vqs->rx_queues,
-				  true)) {
+	if (i40e_ctrl_vf_rings(vf, vqs, true))
 		aq_ret = -EIO;
-		goto error_param;
-	}
-	if (i40e_ctrl_vf_tx_rings(pf->vsi[vf->lan_vsi_idx], vqs->tx_queues,
-				  true)) {
-		aq_ret = -EIO;
-		goto error_param;
-	}
-
-	/* need to start the rings for additional ADq VSI's as well */
-	if (vf->adq_enabled) {
-		/* zero belongs to LAN VSI */
-		for (i = 1; i < vf->num_tc; i++) {
-			if (i40e_vsi_start_rings(pf->vsi[vf->ch[i].vsi_idx]))
-				aq_ret = -EIO;
-		}
-	}
 
 error_param:
 	/* send the response to the VF */
@@ -2678,7 +2723,6 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 {
 	struct virtchnl_queue_select *vqs =
 	    (struct virtchnl_queue_select *)msg;
-	struct i40e_pf *pf = vf->pf;
 	int aq_ret = 0;
 
 	if (!i40e_sync_vf_state(vf, I40E_VF_STATE_ACTIVE)) {
@@ -2691,22 +2735,14 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 		goto error_param;
 	}
 
-	if (!i40e_vc_validate_vqs_bitmaps(vqs)) {
+	if (!i40e_vc_validate_vqs_bitmaps(vf, vqs)) {
 		aq_ret = -EINVAL;
 		goto error_param;
 	}
 
-	/* Use the queue bit map sent by the VF */
-	if (i40e_ctrl_vf_tx_rings(pf->vsi[vf->lan_vsi_idx], vqs->tx_queues,
-				  false)) {
+	if (i40e_ctrl_vf_rings(vf, vqs, false))
 		aq_ret = -EIO;
-		goto error_param;
-	}
-	if (i40e_ctrl_vf_rx_rings(pf->vsi[vf->lan_vsi_idx], vqs->rx_queues,
-				  false)) {
-		aq_ret = -EIO;
-		goto error_param;
-	}
+
 error_param:
 	/* send the response to the VF */
 	return i40e_vc_send_resp_to_vf(vf, VIRTCHNL_OP_DISABLE_QUEUES,
-- 
2.43.0

