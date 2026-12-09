Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E235606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ReP+jEsZ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nD0dzgeI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E71C4057A;
	Wed,  9 Dec 2026 16:21:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pa_4dCqD_ieW; Wed,  9 Dec 2026 16:21:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BAFF44057C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833303;
	b=p1Fq/mZ1TzSTaf+H6217JbD0TwwnAJ//8R6fYo2SG8vv/nRmQl7WtObc7a8NUTIKNx+Q
	 LI0D3nai1iEglzpAHh56aWPvEPlj+Yay4guvDe7ffHZEDWmn8u6STwubAj+NuEmkh0rak
	 8eU1fAujURFSPPTDujITJHe1k0Pin1Cjd+VFsYEF2ItGsrMW16WbhzkM+hsCJKKGk7dEk
	 yiQDMHujoRL6fAYz43GLk8QXFeEoT9Ozszxvqjnmc7/LYws+aZQ4oDIWWQEqNpvkYUrRY
	 NYL7MAuLdWs01aDOclV+H9A16GYTeZ3mWDtFz2Uf2UdAQvus6OsfkLp703OrqFIMjyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833303;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=R7fluzomVNO5t3hMEE81LwRv6O3zr/FiwU7WjGp/ZrM=;
	b=E8IkmS194Hxr0exhQWs5NU2ts5Zs0mK960CJTb2nDtmhJXXHKnXMdz4ZRmmS9Z3YelE5
	 N48f/6CuCC7MW3d9v68f5AYhVu7of23qjYImJ7EY6VeLAeV+EoQEVEyfSnFtfEqzaBs8K
	 nxD556SfuVNfpVKmPbenfJwm8ls3DWW/krAPyU7/7LZDjzV8/MuJNPv6pjN/KOqr2YSAk
	 7UGZWguvRD+CIFEPtNOwKCJgfhH54qtewJp6Coa2E9C1y9/cu6xEooKr0d1xCW9jlYIoQ
	 L6hxyBwS+gwGwNF92NYlUHw21vSW4w3oQzmWxcnuTr2WCPLVVzEDRc5homKl62qXkOw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796833303;
	bh=R7fluzomVNO5t3hMEE81LwRv6O3zr/FiwU7WjGp/ZrM=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ReP+jEsZSDCPPonj88t5xiQ9/c0lb8GQK8QDwqL7fedf52c64GZWtofwbi0oW2gFv
	 tqpPPg4Sm8P1b7Y11Lf7ah25sJPkK1mbl6SxIBK4gCYIJ+f5QGuNXZ16bz6wW0Ftsb
	 tnWkSMjmRUtfj28JmsIA1G1uDm+5bTqlys/4JX1X/FJX0H4QkGx3gQCpmrk1Fb2X/k
	 Z7cKZIbehYuF8AYMjBeRrOXwwKwHSLFuJRTVkjNq9CfQZYR4V9wAI5n2MZyURYAAj9
	 uPfVcFMMqiQNQ0bP1zz7/cS01QsJ1NC9nJ5m3irdtLBTG3tXt4pKBI894rCq5juAYB
	 a9mbto9cH21lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BAFF44057C;
	Wed,  9 Dec 2026 16:21:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FE9E7AA
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 45E4F60A98
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 74f1UqMGw6Nd for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 03:05:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58DF960A9B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f46"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f46; helo=mail-qv1-xf46.google.com;
 envelope-from=3gmuyawckd80257a761z77z4x.v7516cx4-f1axw-4t641bcb.7bd7b4.7az@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=nD0dzgeI
Received: from mail-qv1-xf46.google.com (mail-qv1-xf46.google.com
 [IPv6:2607:f8b0:4864:20::f46])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58DF960A9B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:37 +0000 (UTC)
Received: by mail-qv1-xf46.google.com with SMTP id
 6a1803df08f44-921db6a9009so9309536d6.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 08 Dec 2026 19:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796785537; x=1797390337; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=R7fluzomVNO5t3hMEE81LwRv6O3zr/FiwU7WjGp/ZrM=;
 b=nD0dzgeI6gnqY71T9LQWKTfdSF6RwfMMKvJQ58dHhekx0s/Q6pjFgU2xh7U9sVxztp
 CvbVGbaIhsVbmBkXOL0z2Nc9ynjzlwz5ZCUNyMlrCGNncTmriL9339u9OYFsSFM4AkhT
 YQddd8KktqvKiaVtUlPwA3ReY/7sqYJWcyrDFC+W9QbpotTmZ55hVf/9tIMKvdG3Wfqi
 azbjcehKobxLbZkgCzJKU865VLmzpVH7TVRAkeZTIYUi4ryWxOHQtruBKAa9shTS5Pc6
 a41HgKVV2V9TLOCp1lcqZBimUYx5TiE1nEy66bsK/NfTJy2M00Yf2aNb0dBBPURfvfAY
 ZNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796785537; x=1797390337;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R7fluzomVNO5t3hMEE81LwRv6O3zr/FiwU7WjGp/ZrM=;
 b=XJynuYt1OwksT5b5m3NeMFWv7Rej1LSE97vAuAq80uF6Ph/p+tI+n9NkMQ+s8PwVhf
 VvaPetop5HSwaCBZZnaI59lRJ7QAAWNqEcZw27H2GVkjcXpo42qm8KiZu2XwdpD44RUB
 XKYy26Th8OFa4oXdGVFNq/7lEwd3NtPEWKz8nwuuXdCqQs4HDuRL10T33jK+sptIdjQH
 Cf0terBuPXGdwQFpAf78oBuB9h3Er9ujc0wq8UfAMg4f/xt/57ai+qpWuw4zFzGNrWp3
 fXQ4cpyACy/JlGv8dJXgD91bADj/MhgSUGgiOoUCZUGnixrhC87cNyk2fOnDm+CsqKjj
 qMyw==
X-Gm-Message-State: APuU4Z8uxCUgdBXdhVidYpjkrJQwAppr+KbZ5ivABB6xQ8QaeJRAkuMS
 P7KPLEXNg+1K9hAAcQKrDWT1hgnegEDHKJunxAMSCjt/+aRU1XR8pNWrgsDEenOhX74PoyA8n6e
 4fWtVUWXzxxHXsICTU36XbgNSSA6eTdGI5zj9MR4bWOob5s9OJcOJ5pLKM7LkpU0aYHcV0s0KbZ
 9stAS6x523xOAyiXAJm0qWFGN6nc9Pi+0KvaBcr1wuYFJYwA4gTWiIbbo=
X-Received: from qknpi39.prod.google.com
 ([2002:a05:620a:37a7:b0:93c:2c1a:736d])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:19a6:b0:94a:86a:4977
 with SMTP id af79cd13be357-94ac2f44668mr273702785a.41.1796785536417; Tue, 08
 Dec 2026 19:05:36 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:22 +0000
In-Reply-To: <20261209030522.1257086-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030522.1257086-4-jmoroni@google.com>
Subject: [PATCH iwl-net 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
 joshua.a.hay@intel.com, madhu.chittim@intel.com, mustafa.ismail@intel.com, 
 Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:21:40 +0000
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

The wait only applies for idpf. ice and i40e do not yet send the event.

Tested on an idpf VF (GEN3 HW) with a test exporter and a debug hook
that fails the deregistration, while a peer writes into the MR. Before
this change the revoke returned at once and writes continued for ~27 ms
in 2/2 runs. With it the revoke returns after ~3 seconds and nothing is
written afterwards in 5/5 runs.

Fixes: 4707bf5f6c86 ("RDMA/irdma: Add support for revocable pinned dmabuf import")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/main.h  | 1 +
 drivers/infiniband/hw/irdma/utils.c | 2 +-
 drivers/infiniband/hw/irdma/verbs.c | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 45cc2eda58d0..e94cef5a14d6 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -522,6 +522,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
 void irdma_hw_reset_done(struct irdma_pci_f *rf);
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 5c5a03950a41..c3bd30f5fa3b 100644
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

