Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E79606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 02:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6zTZOMOS;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=huR5HwI2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A5EC80D10;
	Sat, 12 Dec 2026 02:28:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S4xMQn_lkVkw; Sat, 12 Dec 2026 02:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B639A80F27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797042496;
	b=kdNEZIVKj2hkbQTTo3vVvfp23XQF5uyP37OBGNWzVI6mAewIMAOc2VweOdpGnSShA/5w
	 8t1hv2f+lEDOh6poR9cubM1toS0v/lpNPvceNEwhocG/VeHDNTuvCZ0PnSHblB7KPxpf/
	 i0u3Dls6ePKNb0KgrcB/xiaeusys8TWPv7anbkRxuD5ihTMjNstrRZfJG6Kdel1yjv3yx
	 4+uJXw6a08CvhXUH7YZaj21Z9Ngjnfgloa0BT1+dy5BARIHhD9/5ZW6bo5Fy18tkoRWkw
	 OrZXhJ33m0RqIXgdo6RWGE6iaOnHVaFVE1SlvAVVu9QmGo9tadMcHTwLq3X/RPcjhyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797042496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
	b=J968rFukbnPVgfS2a1KpATc3jj0OZ3KM6V8GVgTY+lJMbb2VZuma6q78TxB4ucTFAN9x
	 dlEIFQAstJIFTWnTL6PvA1mJdi2cczO7wAypOkflvKfzoRYrlBxzFtXLmtnp8GmER2jt4
	 VkA+unfmyvQZ+/4MPyM84Gi0pVcsXt7GGLqXfCQo88Pw5jkffJloMX0eyI1sHRnZzWIIk
	 Xs+T1xxZ0ivNJ2Rh66UVtILFhvGCx5AXXDTQXHun9gBmkfQq6cyOMYEofeIY5wYxxHbFJ
	 IZAAoW8U1sd9FU+WOyWd9ID+EVlz+ZWBJkBrIwpdDO2RPAmCWIVgXKuK8oKJZLr7r2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797042496;
	bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6zTZOMOSl3GnUDRmeIW/EqSBiVTmVNy/nZBvGlwKjd6kTPtpsOMz5FU/p8XUaWBdL
	 DM+1krT79LuUWlzUNb5bReXkigdOVKlEJdDcJmdsjn0tUU89Zl+PDwD/Fu3Xcvg5AU
	 hZYRdgXHtMLG9qLtepSfoqcywpYagqWoQHIrUCgtBRt90fch1U79YIIh9B5TT4Gm1K
	 iutw3vmuFIdc66lr+71+6lilxo+rZ84N5ESCXFhZiz9QkG1nS65sOJ5ZEiEDaAjT+f
	 WorRj/tDVXRptkxqKylfAi4seetNoXZN9eDYVmHSVTqNsApJr9d6yyVCgRjrEWRPX1
	 W7Pk8WtuzH/0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B639A80F27;
	Sat, 12 Dec 2026 02:28:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2659CF3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C4B916070A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rs-IIKybqqV0 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 02:28:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0CA3D607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3plecawckd3eybdgdcxvddvat.rdbxcita-lxgts-apcaxhih.dhjdha.dgv@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=huR5HwI2
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CA3D607D4
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:13 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-93f2c0e6653so288918285a.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797042492; x=1797647292; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
 b=huR5HwI2Qd8I/QYkF/DeYieOe4cM64FYPdjbsoxv8W3G2BtwHIYbz3CgwfgAy5Faeq
 pzd7Ktox+NBbYLNTCSoor4jeqPqvlzzxuKMQ82g+EcM3au7AbSVjYSlQLoZpUM3QW0Nl
 /uX4mc6cR+TQMahBFH002C3hVphuKCRTTZJdh8qF8OmdUNDz7VdLY4eoQfiHMYKUZ5En
 sWYGwMDHYGotOJhXyvBK0LriWvn2J143zQqXIFM6/K9cHeiNM1FyZHlbILgA4CafoJl4
 B1XDYf+MzljgFDulmy1YbZnlaj22jzcNpCvLB1taOaX9vMfyEflqrbudMcBlM+VPp52Y
 +8pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797042492; x=1797647292;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
 b=TL/HwG35/L1fbKTdF9phSjRAjSy0AWdqONbx3VoefZo1XaSjDAeMKtJPKUqaWkefAn
 N8M+N7ZHVAnoYyswGi+Ll+B3KnaBaZmiys6SQK5HlerC/WgZ9IW8P3+IQgDNVe6N5s/H
 INLpedwAqrJ1m5O5t+xqAZTouGklfy7TDEuo59ZqKPyXB+hIgubYO75rXGp800DUtCaw
 5RWVlD5o8nnCeMss8J4EgDF3fruV50AYYfxI+0R4YldwDbnQsVZXB1ZRdYWr7gshKp+G
 Cc+b7TKnGNkulUhTthAg/XmH8E/jLsA11gY/hmpV6XKmFrJLSAV8TVypg0Un82OIrOzn
 f8Tg==
X-Gm-Message-State: APuU4Z8L5bT/h8kZkvKJc/qW9qhrlxsM0z5RPgcF8vyRXrwPped27bE1
 rrccll5OIPdlWcZ4wSMuWO0zWS/HfvnzACTWjuRKXy2AnSv/i+t3DMX27c2U9tsKgOK5xDS9U0C
 tLgEdh+QCpWfJNRNrOLRBPE56YWctDqF4IwlVmKHPWkCrcHJp3PcArICJL2id1g+1PNkClDtzJ2
 a1C+4zHjwPH+36ZPE+EN4oMtYwj0pvL1J1cjXxNuqPQOWVpaIqDxqaN2A=
X-Received: from qkca16-n2.prod.google.com
 ([2002:a05:620a:a790:20b0:945:ea5e:43b2])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:40d2:b0:94a:7c74:978a
 with SMTP id af79cd13be357-94afdf07c6amr33474485a.54.1797042492305; Fri, 11
 Dec 2026 18:28:12 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:55 +0000
In-Reply-To: <20261212022755.747945-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-4-jmoroni@google.com>
Subject: [PATCH iwl-net v2 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
 joshua.a.hay@intel.com, madhu.chittim@intel.com, brianvv@google.com, 
 Jacob Moroni <jmoroni@google.com>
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

If the deregistration issued by irdma_umem_dmabuf_revoke() fails, the
key may still be valid in hardware. The callback therefore requests a
reset since it's the only option, but it returns without waiting for
the device to actually enter reset. The exporter then releases the
pages while the hardware can still access them.

Fix this by waiting for the reset to actually complete before returning.

Note: The revoke callback cannot return an error and has to return in
bounded time. If the wait ends without the reset being confirmed (see
the previous patch), the pages are released as before.

The wait only applies for idpf. ice and i40e do not yet send the event.

Tested on an idpf VF (GEN3 HW) with a test exporter and a debug hook
that fails the deregistration, while a peer writes into the MR. Before
this change the revoke returned at once and writes continued for ~27 ms
in 2/2 runs. With it the revoke returns after ~3 seconds and nothing is
written afterwards in 5/5 runs. With the deregistration failing while
idpf is being unbound, the unbind took 31 seconds before the
WARN_REMOVE handling in the previous patch and does not wait with it.

Fixes: 4707bf5f6c86 ("RDMA/irdma: Add support for revocable pinned dmabuf import")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/main.h  | 1 +
 drivers/infiniband/hw/irdma/utils.c | 2 +-
 drivers/infiniband/hw/irdma/verbs.c | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 18e6bdfae0a2..85099ef90af5 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -523,6 +523,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
 void irdma_hw_reset_done(struct irdma_pci_f *rf);
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 1017d5b2010f..1c8124d20611 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -760,7 +760,7 @@ void irdma_hw_reset_done(struct irdma_pci_f *rf)
  *
  * Return: true if the hardware was reset, false if it is not known.
  */
-static bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
 {
 	unsigned long timeout = msecs_to_jiffies(IRDMA_HW_RESET_WAIT_MS);
 
diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9cc1b65eea26..7fd56a12a051 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3723,6 +3723,7 @@ static void irdma_umem_dmabuf_revoke(void *priv)
 			iwdev->rf->reset = true;
 			iwdev->rf->gen_ops.request_reset(iwdev->rf);
 		}
+		irdma_wait_hw_reset(iwdev->rf);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

