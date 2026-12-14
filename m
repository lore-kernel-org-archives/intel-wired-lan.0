Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED587606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 23:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PFdEygKG;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QqPfTY1G
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0B386089A;
	Mon, 14 Dec 2026 23:42:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fzffcgIw2f_a; Mon, 14 Dec 2026 23:42:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2BA21608DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797291740;
	b=aInXkkb+MNKXpGibG/uZUBdI5CJMBTLXURq6hvbYVPT++Tpoawsd94PohnFhwhdLXkoN
	 G3lho8cQ+mb811EZ+tW4dT27dBR9z5IQvdpQWoOOFj/QfQ0fNDeP//Sw8egT0Y4xp6QpJ
	 vTlrI/010vwDno2OmZTSnSx3iC9FmDVnpoPt8AbMgqRKRwGclwIilmDCwNpVvEcwQwMN/
	 2Bqt1HQpP1gobDkK3iDqaWU4Freoj1VH/SmzaRpmcd66R3pMWUqjgCCHFgE57+5JcnLDs
	 /7iEhgz8c/cgoe/bPWvwxygF7S8xNDTWYk1429JFmyLCOa6LfABfOSj5c6j17dRh4XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291740;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
	b=JgV37m0kCzh4xUj6B6jR4HqdTqeb5FLKWvhXvGbMJndTrk1h47bfYprJOPFW8GW0qID2
	 7OP20Z+7JMcxGs/v8orn6/oHr+xCtwllNGsjlirTd3qI73jornMlgSA8KLWZlc5OjuZ0T
	 DlmLm98E+6YNmHRYIwJGySBB8hgyOv8QtrXAj+4lcDdOw6wOiMZK/cJsZSiYvKYxzEP8v
	 pj/sVC65wpqWwTK9uygOEGXm4/eBDzkxMEdIuiplT4DKhBLDzVCLsSzwzyt3bVYAoHmmz
	 dNqScYvnibp1MPBKN/fztbG7+XVjDOjgqS24vD2a3WwJ5QEs2kEG+bgS4xNmd3QDs9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797291740;
	bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PFdEygKGiRXv17W+D4xPUGB0ugygR8jIoMm2+PBZSqAVbIhxXnaPvIISxhbkL2QTQ
	 pcYgVuQO/t+yuRqnGtWooQMuMrkDTw1ofNmE0uzjthkQWlVNFye2DnZyPQl9e3ncH7
	 ZOfmoLgmatZ99YH3IdARVxfL1fOilZsKVWQH99CYENoDUWarIkQK9/eXAIntV0Px4E
	 TDbXnqyVZF/PDoEU6+vWkmRM0f6DK+aUS5yiop3TABlqsyaJD3mK7wiZgdW6UpoEbO
	 uLh0Yf84Ng3cvyAGdORgqSo/yfc4lYXRIz/zcuWL2Ix5iNyZ67Y46cnpEI6vkrlNOg
	 G6BEHIY3IJ/uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2BA21608DA;
	Mon, 14 Dec 2026 23:42:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 79F8DD7
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5FF84400E9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rH1MlthMSleD for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 23:42:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A9D6D40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b147"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b147; helo=mail-yx1-xb147.google.com;
 envelope-from=32h4gawckd7cgjlolkfdlldib.zljfkqbi-tfoba-ixkifpqp.lprlpi.lod@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=QqPfTY1G
Received: from mail-yx1-xb147.google.com (mail-yx1-xb147.google.com
 [IPv6:2607:f8b0:4864:20::b147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A9D6D40068
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:18 +0000 (UTC)
Received: by mail-yx1-xb147.google.com with SMTP id
 956f58d0204a3-677c4ca22c5so398045d50.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 15:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797291737; x=1797896537; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
 b=QqPfTY1Gnfz1fS41qo6qNQZmlVQ0pT9N+Np8kfUai5cDAiSX/8up5M/P8zQ1PWdGyA
 CN5ljItF3/ctFoaCyqAF4t/hikPfsNOEHTtB6c1QnRWQoGqxLPv/A/XFmBz97/wGGvpE
 Kvh85fyFzBgmyyhwIeEhp9NEH6Xh6okuw1AvujFGZG5kel2hNUvpnS3lhDdkob/BqZ9r
 a/W2OP+g+/K0F/2V/U4o0Ok3pWU65zw9rvt67cv6lUI25Weca70i9/MD5LojLR2eICxv
 jwsfq7FJHTuL4KYTn7jSwMPwcLIRRYwaW/TJVXHTyV/5AOOiWt5D+omlD4dn5f8VBn7M
 uywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291737; x=1797896537;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
 b=sQCNb3z/NIqhQKl3Vy+i5E6MMOYwsbtD81HzQALSNtkrFgu2Tz1N1IxFy3mx7D/r4V
 OWZlUZXdNhX/XZXeoprWRhfASdof3Tb3q5fb/8VOhRlcnQv3ejDppPCC63omL7LnY540
 jsWFtSJTlIS/oiZXBKXFZbAwurNF/AqDfUSiWim2JY8SjRmJKpUNaY0wg8fMMWF9S82P
 QEeyZTL9Mw1u2yT2d5ISb72t9+3xXh+wauuEh855V4ur3x0UYeyFXnVhXRwjAy2PgUrU
 R0W7zjYV6VTkNxQXYDSxVqhTNFCwfefyZYXd0dWxTm2KrpQQ9FQIsu3Dtzr/pt+aILni
 0+jA==
X-Gm-Message-State: AB4q+uF1Mvd1jyqXADLOQuG2JOvN4pbL9U3m0YqkoUmay9lkwWydWxiZ
 BGrVPTuQbmjq3bGVvLwm6Nagnm8mp6T0d7twJWvjJ4w9Ikx1ibg/9AsqRdyX9swPDgChnenclIK
 mnD5yKO7vJgbbccMKG7Ttd+oQLtG6MNbwAhrfYDCEj0/Le1U8nSbSZkZmtcexyRzln2f2JdLHV+
 uMuWbjn8wujrTISDFt9rbsHnxADz42iFOY9zhsMCrj5jB7L7U7ka5BKeE=
X-Received: from yxkf4.prod.google.com ([2002:a53:b244:0:b0:67d:a2ac:9f27])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:801:20b0:679:9e60:346c
 with SMTP id 956f58d0204a3-68093aa71a7mr142116d50.4.1797291736909; Mon, 14
 Dec 2026 15:42:16 -0800 (PST)
Date: Mon, 14 Dec 2026 23:42:04 +0000
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234204.3449583-4-jmoroni@google.com>
Subject: [PATCH iwl-net v3 3/3] RDMA/irdma: Wait for the reset when a dma-buf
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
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

