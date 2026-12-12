Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3740606A330
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 02:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WvD30GPb;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cxvTT+J2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93FAB80D10;
	Sat, 12 Dec 2026 02:28:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GUhkjIo9OYnt; Sat, 12 Dec 2026 02:28:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B4DB080D1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797042486;
	b=jMvUS6B/uI1j7WLAXRkBekt3142kc0BX1xe+akS09efdpfImT8zeX1NW83zACzONniTO
	 ZlwoI1kRMjCLB1Mq47TWjWP+zs2TD845MExN+YV5rxko1edj3KmEfnTjYEsUzSnNaycJU
	 lYoPhB09mdhgatlioh3/baNy+6CGO0ZSQ7Qj6B6kGEEpYNJw55C00u3aAFge/L6uoacff
	 6pEireVaqnHO0Y30roE6MhhUvOLN/2+m4rpshBEZsR3oMD+A9a/PSIoKSt9SalumHZoJm
	 p1fZI6N/ZERXBsPflNjxUHdXZiWI+Qp5tkaqTB6Fyh8dai59boAnJPKSuo2Ud5a1GjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797042486;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
	b=UEqj+yfcDY9ZrtqTNZ2yzAH/c2o9IXEgaL+je3UY7nb5MGNlSktgv5O0sFwWBhR3fq+M
	 Jk7R1CHalOFR7Gb/JF7wvmZrbak5Cvi3p+2SqeHO+dteDizj4QIqrah4cGqhtjh7ziKOk
	 hY4S7yMVPYT5jF3sJmPhyme4Ny8/kissLCtUOEq1mE0JZ7BgqpgbbiiXQkEuY7+QQTY3c
	 MTphEg2mMyPUIOIWAZvnaLMIgAcGQfQ5oHXFC+jTo/B/WVWa+x9AnCMQ303RbIoVhe37I
	 rsWgHXoFgjOF0cBossUxjZGgoWY09DZQGx+ItE/KBoRqr8ilOr+gt4ZH50+NKR5KLGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cxvTT+J2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797042486;
	bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WvD30GPbmBhQkjYYMPDZGsOzoE/nZEg2oPM96sDmaB5d+691jAABMnKe5wLEsjp8Z
	 A1iwwnaV0XhpSWrN4AnxJwYDL3wn1ouLjoVi5V4mmFIpZ9cW3bO6R0IO6b5hhbZgQE
	 PXge+bA9pxFqJ3nH2KBYH1h2hNoZ+Bg2D0hgWz079j5f1ezpa4AC7Oew0BhunE4tzd
	 FNVxUAPpLrtA2bec2z8tiBtUlZqrKL0YG/pM4x2UTQMfq0retSqfFQ7KlcxgR+7wD7
	 XvelMBw385qZ0GD074x8Pjd9KiETYKepJF8oT7S4216fn40Q52vqWlEdDmTBu9yly5
	 52Zyujyshg+Ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4DB080D1B;
	Sat, 12 Dec 2026 02:28:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 15F1E750
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EFEAB80D1B
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TMbS8ufaMnLT for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 02:28:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D39FC80D10
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::748"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::748; helo=mail-qk1-x748.google.com;
 envelope-from=3mbecawckd2ynqsvsrmksskpi.gsqmrxip-amvih-perpmwxw.swyswp.svk@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=cxvTT+J2
Received: from mail-qk1-x748.google.com (mail-qk1-x748.google.com
 [IPv6:2607:f8b0:4864:20::748])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D39FC80D10
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:03 +0000 (UTC)
Received: by mail-qk1-x748.google.com with SMTP id
 af79cd13be357-9495af07676so270800585a.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797042482; x=1797647282; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
 b=cxvTT+J2pVGTChLh6fWUltr1LgxtEKur8B/9koQt+luonqyxCrccKkYSYUN0ym5sR+
 FkASPwbulvvKS9h53tLgztSJaKR70dkXCrUK7HQBmYxMy/V3R5bzWj78PSb0XsmL+zbz
 M4QCVneXX7ww0Hpe3Hf5OZ11JKw+flb0ac0OAtN3xqbvP3XqohxD2LUrUqHN5755tmMw
 I/jWdjT8U0N6WCtccIyL8WqV7zHvW6soZKNKwqDiB2VXu3KjLpWHvyeAlqZarE5TghGw
 CjoXh+bC020KjIY+CwFc3wq3+nECfBbgUJTrlSS0Qi8HmQQjIipD3EI3UaiwC8DkWZqH
 V5Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797042482; x=1797647282;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
 b=aybnRvRhCvBUiKt0Nf/Vm8CiCqBiXD8u3uhOagY9Eogm/ZFPzl9Z7cAtk/mRF2ooMj
 DkHnh/uMXP/dzkuxppZ4UN7hEJaf2RlYa2wFUu+YIMiWiGgcMyYKFYVe77vpFlJesGMD
 o47ZcayWSaac5mOfM5+yaiyxgcxDQuHqWscaHSwzuHLdRSSdHyjo7YtxmLN93HDZ7672
 F1fop/87DDYp3ptmukxgVOxPxJTvB/PGQE8B2v3Ip6ppVEYDQLCKqlUeq54FlUF45604
 R4d+EioTnGNOlyCC4sZrxL3NE6SGywOE9mA6fICLK0duM2up43GBapjTTE5Eb3Zk9lBx
 CFSg==
X-Gm-Message-State: APuU4Z8nhM5mR0iETdEN0unmOA2b1nUgc/1MjkjxaZLeUKcbfc/fyLrF
 8JEmMQcEEqmQIVzE9qeBUPBMQ3eWpET07QQS9DnbR0ekQbF4+R1HlnN4hNwJ5NQo9oXnwtzqiHp
 0grGe0G9vR9y+6JxhfmNoxp8mkOmk6wVEJCvKjLHA7A3Aj6CDhOJsjzfFiziNsAbm2YWw5dqQIY
 DnbeBGaRDbpnGBeZeO/g/0FPblany4WgYEPaD/H+N2/wXqNjktQmG6Uh4=
X-Received: from qkbdc26-n1.prod.google.com
 ([2002:a05:620a:541a:10b0:945:c1cc:1391])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:45a7:b0:949:a139:2f2a
 with SMTP id af79cd13be357-94ae6aa7655mr666467585a.9.1797042481811; Fri, 11
 Dec 2026 18:28:01 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:52 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-1-jmoroni@google.com>
Subject: [PATCH iwl-net v2 0/3] idpf, RDMA/irdma: Wait for device reset before
 releasing memory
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When irdma requests a function reset (for example, after a CQP
timeout), idpf removes the RDMA aux devices before it triggers the
HW reset. irdma rejects all CQP commands once a reset is pending,
so the destroy calls made during device removal either fail, which
leaks pinned pages, or free memory that the hardware may still be
using.

Patch 1 changes idpf to trigger the reset and wait for it to
complete before the core is deinitialized, and adds an AFTER_RESET
event to notify irdma once the hardware has been reset. It also
adds a WARN_REMOVE event that is sent during remove/shutdown so
that irdma does not wait for an event that can never come.

Patches 2 and 3 use the events in irdma:
 - Patch 2 waits for AFTER_RESET when a destroy command fails
   because of a reset so that memory is only released after the
   hardware has stopped.
 - Patch 3 does the same when a dma-buf revoke fails.

Patches 2 and 3 depend on the events added in patch 1, so I think it
makes sense for the whole series to go through iwl-net, but please
let me know if another approach is preferred.

The wait only applies to idpf. ice and i40e do not send the events
and are unchanged by this series. They will be addressed
separately.

The series relies on "idpf: wait for the reset completed state in
idpf_check_reset_complete()", which is in dev-queue. Without it,
idpf_check_reset_complete() can return while the function still
reads as active, and AFTER_RESET would be sent before the reset has
taken effect.

These issues were hit in production when an unrelated device error
caused a CQP timeout, which then caused irdma to request a reset,
resulting in the IB device being deregistered while in use. This
resulted in the IB core warnings being triggered. After digging
into it (manually), the potential DMA-after-unpin scenario was
proven with a focused test (all on GEN3 HW).

Tested on an idpf VF (GEN3 HW) with resets requested through a
debug hook that simulates a CQP timeout, with the whole series
applied. The details are in each patch.

Changes in v2:
 - idpf sends WARN_REMOVE from idpf_remove() and idpf_shutdown(),
   and irdma stops waiting when it arrives. This removes a 30 second
   stall during idpf removal (Sashiko).
 - ig3rdma_core_remove() only cancels the wait if idpf has not
   started a reset. If irdma is unbound or unloaded during a reset,
   the removal now waits for the timeout instead of releasing memory
   while the hardware may still be running (Sashiko).
 - Rebased onto the current dev-queue.

v1: https://lore.kernel.org/r/20261209030522.1257086-1-jmoroni@google.com

Jacob Moroni (3):
  idpf: reset the device before removing the RDMA aux devices
  RDMA/irdma: Wait for reset completion before releasing memory
  RDMA/irdma: Wait for the reset when a dma-buf revoke fails

 drivers/infiniband/hw/irdma/hw.c            |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c    | 20 ++++++
 drivers/infiniband/hw/irdma/main.h          |  7 ++
 drivers/infiniband/hw/irdma/utils.c         | 73 ++++++++++++++++++++-
 drivers/infiniband/hw/irdma/verbs.c         |  1 +
 drivers/net/ethernet/intel/idpf/idpf.h      |  3 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  |  5 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 22 +++++--
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 +++
 include/linux/net/intel/iidc_rdma.h         |  2 +
 10 files changed, 131 insertions(+), 12 deletions(-)


base-commit: 33ec2d72c8af38fc24c550d1bb5ed05f701dfe4f
-- 
2.56.1.987.g2ec0ab4260-goog

