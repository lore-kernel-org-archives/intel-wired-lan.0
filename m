Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A688606A330
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 19:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wa1wEmtF;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pI/CWuGs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6196940520;
	Mon, 21 Dec 2026 19:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vtpse_n54EQ3; Mon, 21 Dec 2026 19:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA15640514
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797882332;
	b=a9fwQcdhAJqxRP1U5MDM6exizk+2rbHtP44R6wMOl+eu/R+2BOGg0UoHyVO52ig54gZD
	 Zu9tN7sfFTFA2523mgFzdgnFXc6eP5N1+iI8hkBcbOP9FlAQOyD5tOJ4uNS8RhUWFQvd4
	 7DRDrzKrSVFAIoDjOzh5s0SngjEdp4/YmlVwz5EE5lJK3MEAdKUWWGAcfS4ag1LI56rLI
	 iMMYXe3mFVMPBd+ipk5PRjU8VlXS6rJ3nfCBBSI9xIe3DiZ19FG+pDJU79mr+dBIOXYF6
	 DYLgfyxH6Jrbo+GrKwICdN+ArhFsJjmphpoCRYiFOyW3tOQTOniyVdpi8NqQg/o2WEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882332;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
	b=Z47IvDsrhjK1PoaW1SzHZ0UuTQ71aHAMYdcTxX2wVm54SS8wafXfnRhyv6T8WkXasY1u
	 lclXihaSJFEG2p2FUl4ymbsLw128W/pM0Cd2OxVGpZP/ovtzSPHc8yY8duDAVsdtPtazQ
	 fsqc1ho2lByT74DIasZZOjkAKbkNZirqXZ7UbeR2rirnNM4G3/e3wnnJrDA0FVikOkvBi
	 pXqEXsZuOYAJR3xW6kcY8zaNe5MUMtbO+F+YF4ULyoJjx5YzPIjT79SoiPoQYFg0xqVYg
	 I+Gv6DC1vp4jINOQ8rsKbKYnwUSEtoeWP3Rh1GJ9ddWxUfMnnV1S39rVXBjEiQj54rA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="pI/CWuGs";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797882332;
	bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wa1wEmtFoUEXraFKgMtzCTg9m/GLt7uj/H4dtdgyd5eBvqzbfyoKw1rLfx0BRKzWa
	 rPY42lqyCYQ62VJieyAf3ngz1iJ8VZELiWdyzuRt31PTm2X2xHisJaDr/1BX+PwZJm
	 0NcL7j0g/x6WpBQvhXT2m5J/If2Ealen33fuQp4rDss3B5A6Jt4EtsvWH6aAQiul/T
	 OvKYzMewBpqgDaFZzrpElrOr2lggjfPUIjLbMvxu++G08M7QzVzVaDr9175WJZoU0Y
	 MSZokU/DVLpKNJfaynN0ez1MdUY2vXmYY7JTI2yydzmjQO6St+y39GX5C3SnT3+zC3
	 TtDVkwTrTYsxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA15640514;
	Mon, 21 Dec 2026 19:45:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A2CCE6C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:45:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 886FC40514
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:45:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bbJQaz6aFq0g for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 19:45:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9BA8540513
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::48"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::48; helo=mail-oa1-x48.google.com;
 envelope-from=31yepawckd94brianvvgoogle.comintel-wired-lanlists.osuosl.org@flex--brianvv.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=pI/CWuGs
Received: from mail-oa1-x48.google.com (mail-oa1-x48.google.com
 [IPv6:2001:4860:4864:20::48])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9BA8540513
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:45:28 +0000 (UTC)
Received: by mail-oa1-x48.google.com with SMTP id
 586e51a60fabf-5152027e852so9644fac.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 11:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797882328; x=1798487128; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
 b=pI/CWuGse5LFFJVDyFvJZBrmSPHfHAZdUFLMeiNzGUG0COZSYs8wH4ck759Lqq10re
 UJLP7D/3+sQP3zCUZOh15jfdXgNzyO4LS/yvjDrF7QIik8rztbyppX99M16jmq2kCvAZ
 pllXMh5liebVxFXgPcRZZS+K3Nuyftl/cR3sQogEMN2ejiPHrKrO2SxiJU/wFYJbxYCG
 WS/hOGSF3BWIkjjMZLr/g5yozXOu1BWYvL7Lg/X1RAX4ZSF3aJxTYZr9o8TKxTlXV2XK
 x0wMqpuLr+YkD2LWrScU2SvKgxeDsFvw6/kavznWfvzAc3WZ+riyh6sfWzVE6o663qnx
 u7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797882328; x=1798487128;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
 b=Rs26Y9iIpWHgB9Li4oU+n4OOAQhKG6IaAxja3WhArZTPPFzTpJgnIVXS6qlMxg+6EE
 NylpTMjF75fxHskUM9/6MpS2cFvxPVAPSrBvnuM1D+49zMOO51zRacNLyHY+osZrqbiT
 Uoo329muT4TN/viY8ndCwFeIesJHPGj7LzifFuQ6gdj6ApQIVk/ZiB1GLfpvH0gBg+1o
 gztcRZvzyAZZBHALCPSYdd9lD4kRVQG1dfagaCJsBfC8EpdHtGsa+5c4R3yM7V0HCPYn
 /6JDJZlmIZ7jq0H8qnRxeYItSglN1n2wLjPb5ieecfxJPjRT8UXRIGvKJja8Uz/8HcqW
 01Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErFTW3xIbVxvMwcS73Ffg2+hLTzMF1me0ggjDfh6QSee5RdPhaolXde1T62heClkOkePQLfmdYeZEMZPtTA+jGM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHDx2+D8CQf6q8E3cZBGMYt6LpgJDYBdyXkNrxJqTNgk/6zCv7a
 CC4wPHD94sWHb4//BaPDFUI9wl1rmNs4yMx42bQgxOvB+P4YUYpB8DorefvLQu12/+B9sz3XDjr
 LYw47BnO95A==
X-Received: from oatk28-n1.prod.google.com
 ([2002:a05:687c:439c:10b0:50f:d119:ebad])
 (user=brianvv job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:e386:b0:494:a88e:3edd
 with SMTP id 586e51a60fabf-5121cf2fa56mr7358879fac.49.1797882325250; Mon, 21
 Dec 2026 11:45:25 -0800 (PST)
Date: Mon, 21 Dec 2026 19:45:22 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221194522.946791-1-brianvv@google.com>
Subject: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
From: Brian Vazquez <brianvv@google.com>
To: Brian Vazquez <brianvv.kernel@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org
Cc: Madhu Chittim <madhu.chittim@intel.com>,
 Joshua Hay <joshua.a.hay@intel.com>, 
 linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>, Brian Vazquez <brianvv@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-27.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
qid_comptype_gen to determine whether hardware has written back the Tx
completion descriptor, and then reads the remaining fields (qid,
compl_type, and q_head_compl_tag).

Without a read memory barrier between the GEN bit check and the
subsequent descriptor reads, weakly-ordered architectures can reorder
loads such as q_head or compl_tag ahead of the GEN bit check and observe
stale values from a previous ring wrap.

Add dma_rmb() after the GEN bit check, matching the Rx completion paths.

Found by manual code inspection while debugging an unrelated issue. It
has not been observed in practice and is hard to reproduce, but it is
possible on weakly-ordered platforms. Built and booted on Intel IPU
E2100 (8086:1452).

Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Brian Vazquez <brianvv@google.com>
---
v2: retarget to net (was iwl-net); add how it was found and test HW to the
    commit message (netdev bot); collect Reviewed-by/Acked-by. No code change.
v1: https://lore.kernel.org/intel-wired-lan/20261209164955.540174-1-brianvv@google.com/

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index aaa3ed3b744b..5d43c68e866b 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
 		if (idpf_queue_has(GEN_CHK, complq) != gen)
 			break;
 
+		/* Ensure no other fields are read until GEN bit is checked */
+		dma_rmb();
+
 		/* Find necessary info of TX queue to clean buffers */
 		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
 					   IDPF_TXD_COMPLQ_QID_M);
-- 
2.98.0.rc2.307.g244b56dba8-goog

