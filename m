Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA55606A68C
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LRk9Ipqa;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aVvrEZE5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 675BD81119;
	Wed,  9 Dec 2026 16:50:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f_dxljlveQwm; Wed,  9 Dec 2026 16:50:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 487AF81114
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835023;
	b=DIjUuGeKzEjxsCtGR9ufEMzrjkzKbQ4p8zpj8kqlaffhBbjyp7+Z6p9v28dcHJgi5bZZ
	 KL10KMv7+3ww869hjqCW0EBry9f9iHAoJRv9oXyuB0IowVZ/I31KiV7Dp3swZUYJj4ZaB
	 m0Ll9vUy9m1MxubyePXOS7556km2ybqP+5uJzZqCZfUVEsdw2wloy6QWCSoKlu3rl5Fmw
	 0S9UvRI2rf68rAFPmOH5flAJQXpUNSvqfMhqaeO1+Cal8i4mwhm8JzRQF/84wM3FqKgo4
	 1twUREtCeDN2veZBRLXBYwqe+YM15Upnj5GC6LLEpmeAevXdB9pXSTStvOpeV/XoEvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bk0lPRbDS3mrGOpxZMQnnrVHuBjiFKRVCYvKKq6yVoA=;
	b=jOK5xcmhrGyAsKcaCvFIovh5yHKBGLjrWHuy2SfdWLUSqko2BESVO3+y2buglJ8oFSco
	 bM3fENIlqzPQgGTlpf59Et7PbrVxv/YvCqz+a+Kr2rrueGvVC8Q8XvVhB386J6QBK3ms7
	 vjN2HDUGLmjJ0k43nKO53SHggsrbtnMLBrB/FR7TVT+bBp2QhkBSR862fIq3W4Li3FzlM
	 Vm8m4kR+M2+KnHIdIGo9PYAOYk6wPMiTCT1qpzEsPG68J+pllEKK5BWybo4sEQX8Yaaf3
	 yukiOZPyKuGthVZbxWshZpd0Ceoo3N2NyZBKQcfRtuwZJ7wcBhFsUUqwTjuh0CWNUnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796835023;
	bh=bk0lPRbDS3mrGOpxZMQnnrVHuBjiFKRVCYvKKq6yVoA=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LRk9IpqaSEvlV5J/LVgquXqMt8Re1+3X+H3EeQVRzK5wImsheHCJtLEEsG6utnQTM
	 uhcCc6nItqLqTQLPwJLenPbu4MnXOYCPqyz5YjW0u/yVVHZb3qeOaLrtTkpBWL1gd+
	 y4yoG2GmLsrBgk1vlqfYLG5tOUGB8C81XikawZz5tqUxvj7uiM4RFGJ5bfuxNQB0+X
	 hm5E+Xj13vf/Te/ygW9G+OMoaV0McLLyefGnWXK2BpsZQ6NCvsuwKwZ8RcYHFU5fDu
	 WnowyPnOLuvxiyC0Qal+HeTsqKrAzJBptkqMSol4GYnAljT3ZjIhtdW7rZhBGcxrPv
	 6IgESyOtEcV5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 487AF81114;
	Wed,  9 Dec 2026 16:50:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8760C2FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:50:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6E221606CF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id khhjl5H-OVsD for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 16:50:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B455060685
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::248"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::248; helo=mail-oi1-x248.google.com;
 envelope-from=3yoyzawckd508of7kssdlldib.9ljfkqbi-tfoba-i7kifpqp.lprlpi.lod@flex--brianvv.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=aVvrEZE5
Received: from mail-oi1-x248.google.com (mail-oi1-x248.google.com
 [IPv6:2607:f8b0:4864:20::248])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B455060685
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:50:20 +0000 (UTC)
Received: by mail-oi1-x248.google.com with SMTP id
 5614622812f47-57f046962e9so713996b6e.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 08:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796835019; x=1797439819; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bk0lPRbDS3mrGOpxZMQnnrVHuBjiFKRVCYvKKq6yVoA=;
 b=aVvrEZE5Y9hzYY7GlJzriBG6MpyGz+68rS3/PPJl2Z18M7djicMagQFjVsJF7ZLsjn
 HjBQLh4YADF8eeGieTSJlDnJyoFTF8xogvubIASSr+eyJoDOEatBf0d2q/GgmCk/j2Mf
 vU4qnW6wHs/L90POSHTCkl8PBpl9UwpqnC80K3luAJ1Q5WrI2C6opgeGeNkJSxxMHWrX
 DI2WsOpkEMIhnERATFCMIOzV3zP8D41joIsXA2CJjOhliegZPjmUhSpaOo+ONVjZKem8
 a57TfqMnxFhEk1wGLVXi9UqPpHxXJveIIEn25j1+6ep5lMar2p5mDxMburo4jVq3ZEHr
 pDcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835019; x=1797439819;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bk0lPRbDS3mrGOpxZMQnnrVHuBjiFKRVCYvKKq6yVoA=;
 b=nQaXOX6j0A+U68VOH5ZkVmT2wOJQyNKvqo/LJrS1H4tKuklRXsjnFw5wloLHplQKvo
 dqnhXVHbOUVJnsIHV75zot00lUa9E48DQTj1fD8NZyTTI0eE8/7Md2HLrSBOjghl900Q
 GsttD9rx7zrMx+1H/3YehkIIh9kWsRnlE3y2Sh2r0cZKCi9hYFmJ3+mZXVJHfg7HgPjc
 e/GomcFsC+Vkj/Qre+d4alvPcw+UObslkkPV2NsN7ZoMV7PGbLnkSyeYiL+XxqLJM9hE
 0RvwCmzZul4z8icLjjNO4nKwHbpji0pLe2HRseA+3AiikjGp/9ZYw+AC6/X3PgVhmulm
 yR4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEqensWCTQqsdS8fbVIOm8ZGUjjpGsj9tcMyN5N0rSPePTrlgWu117wACPcdQLofrH30Ly7QlopFnlZAGmgCJA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHQ1YuOHceCwlEJ7avk1ITT417ibtf+jup5M+OgJnpn+SUr1ZH/
 CzQkem97GGna1gZWSZgVu5NFGYnwbikdECaNIYRcwkgE7lwGRgixvq3QaomDCUKVE+9zcyLAtLE
 zG0FkKFy/jg==
X-Received: from ilsj13.prod.google.com ([2002:a92:ca0d:0:b0:51f:7667:1233])
 (user=brianvv job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10d2:b0:574:93c0:5aea
 with SMTP id 5614622812f47-57f93e9520cmr2647234b6e.63.1796835018927; Wed, 09
 Dec 2026 08:50:18 -0800 (PST)
Date: Wed,  9 Dec 2026 16:49:55 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164955.540174-1-brianvv@google.com>
Subject: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
From: Brian Vazquez <brianvv@google.com>
To: Brian Vazquez <brianvv.kernel@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>,
 Pavan Kumar Linga <pavan.kumar.linga@intel.com>, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
Signed-off-by: Brian Vazquez <brianvv@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d5..113d18f182a2 100644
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
2.56.1.987.g2ec0ab4260-goog

