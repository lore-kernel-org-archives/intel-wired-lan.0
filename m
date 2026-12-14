Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F932606A32C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 23:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A9Ul+Hk3;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dKn6rVDn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A2B380C64;
	Mon, 14 Dec 2026 23:42:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lbRsIMzlPYKR; Mon, 14 Dec 2026 23:42:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 576B380C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797291732;
	b=XJ/VwvL3jyGV0wMlCelz6E2HNaUDx/Gziac6D9jiVV10cgXuUQnLKyXL7JxTV2mD0G1e
	 4O3Q6rnq4hBNPxLn0myIL0G1Dbf3VSQUtzhhqRjTuMQNg62yCpbITdu1MYCZcz4rwhJCu
	 aCzNAg/CBUc6BYp8ROYB7v/VIBvw/q1dSEAke+8s3USdGfFd4iY6z5fra87YNMIYYdVCa
	 ydUSNCDstSI3s73Lzo6yigA/+o508Kc/z+IuxenEzrcMfP0tKhWhAFG+SmoUPTzFjG9wp
	 dg81p7r3W56GaM/2hSIsFyNM3aa3td99WBE64xinNHRH/QMoq3hp2oAY0F5lpfqrUrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291732;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VXXihw8HwfctSCuAEVA79fQh5w4bD1wAnoh5PQrWGoU=;
	b=DqEKlAvzlPfhTKxiClDVecfqWZQLIWSyp+FTSQzLmygl8oa3SIkNdFVdhve0PHMrWVoR
	 nYm/g2t73Q5573svCeHaeyw4Mm+ktlqFAKYTtnteLX9in9dJdzra0y3S5cNBGtgvj5M7S
	 A3acrCbGZ1bV61UzcSvqsnWnuIi7pjOioHYHFgq6vhT6XhpVeAI4oLClkSGv6D3FdDWlI
	 yhrw8rr9fQg9VXj5aUagOXqEPTRlhKjcU/9pP1PZ+JaeF9IPAlJmQf++DLuFSiO5D1yLf
	 536wOthFojit53+hw5HiqYywSnT2jupVj6WElonLaru8NykYMGIwd2/aa+bv40cQx1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dKn6rVDn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797291732;
	bh=VXXihw8HwfctSCuAEVA79fQh5w4bD1wAnoh5PQrWGoU=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=A9Ul+Hk3X1gs/FFUAj2fUZFLK/XD24oGSPNimrS1uA5V2S2s/EnS3VDs8E6nZJbrp
	 DotZcCvz45LldQ7gx/cwiUyvJAMM9nJiZklnplj7hiErSojrhEVZgHawGrumEBfM5C
	 HEnpZnl/hRTKkNBC74M+jiu5hwdK8DwK7JLRfwG8wrgNaTDp2bbLRBg12gXnkJfTfP
	 y2XAHQOcREPQty9Lmwv4tCc8WRT3+lgUrF0+ICExLYqvzR9wYz906vO9RrIR4SKFvQ
	 c8nHOdrogg9kJ2dC8sPeE9o3baPoN/NbVxX4tBV+CMypRyvcAcQiJY1nZkiZsHNbgu
	 Hdp4IHJi6W66Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 576B380C77;
	Mon, 14 Dec 2026 23:42:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 149DFD7
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE93880C77
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LEhgvyhjwrt4 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 23:42:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E532180C64
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f47"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f47; helo=mail-qv1-xf47.google.com;
 envelope-from=3z34gawckd64xacfcbwuccuzs.qcawbhsz-kwfsr-zobzwghg.cgicgz.cfu@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=dKn6rVDn
Received: from mail-qv1-xf47.google.com (mail-qv1-xf47.google.com
 [IPv6:2607:f8b0:4864:20::f47])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E532180C64
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:09 +0000 (UTC)
Received: by mail-qv1-xf47.google.com with SMTP id
 6a1803df08f44-91b937ecbb4so756536d6.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 15:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797291728; x=1797896528; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VXXihw8HwfctSCuAEVA79fQh5w4bD1wAnoh5PQrWGoU=;
 b=dKn6rVDnZn/My8kpRaAA+KBMkvXyEl4G/4FMPvUBrChbwG1eR4tFqVQjWHV6h0M2EY
 uUGtnVLfzmtEyGGHvVZQwVZVyCzGVD4VuDFrYszoWA+jHXateURZdXHNgch32xTvxJ5N
 SwSf5pioGxwU72XPK5+6gL71IDA3QMBRacShsdqfjj0846UEUpdLcoduB2nNydrjJ/rC
 J1smOLxKg/xPSvotezjw/G1sKsfBd34q8aRU7cXTgu0UNBpYy8xr3vEDdgF+oDvXFgDo
 LbhbXd56K/vjRuoRJpAeXh4NN3YlLC7u5WVSJONG3ct8KkbJXpyvBkNwKoPFqB21iCq/
 Dn/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291728; x=1797896528;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VXXihw8HwfctSCuAEVA79fQh5w4bD1wAnoh5PQrWGoU=;
 b=QsbhdVe3inZIrd7kWWoMAa84QA3aJlUn93sDowKwNJvPr/DNNlgUeF+7g4z9MBNKi2
 nsfqq26ek/1YrcmAAoQOoZqpeQJ1qZDPAo1XTAtleHRYH+6UEJIsB2Jr0wu4/1GIF5Dm
 1cG635d6flCKozC1Kp8t9aquidlAD9TbC9RAllTY5qrBMnfL1knSrVRg8dw5qaYNPIK6
 53EBR0T7rOBI6GWCa8koI6j+iLXkMYTqiLVBlsNGtjVJfqycLfcBFeV/BZr8PHVYVv40
 jhRGZhUIGEfzGPLgkcOpm6qu9QDebGF2zrgV1wMe2D63cIU5EJlQs8CMzfJmmgeYPLm9
 rihA==
X-Gm-Message-State: AB4q+uGwDi4I1mFkbqU8Rm0brKyyFkPFQSrGqGFKHGjJbV50PNW6Rdki
 xVBMPRo9Jazg4mrsMhJAXcPUmPP+qGbwQrDlZ4mFMH/Wk4ZR7mvK450MFgdyJWGQf9gcKriRjXc
 Xbx9/V8JGOIOoCLh6bc3jls28nmJrTkEgH9aDikr5qZEaExcoXktq3SJQFfaAwLw4/PRNeSUIUu
 Ltoz2TvX0RtWniT6DcRoef0ctKiiQ96B4X0U4sv2ULPoyxVuuTyxV3cE4=
X-Received: from qvww11-n2.prod.google.com
 ([2002:a05:6214:80cb:20b0:923:e7c7:27cf])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:4a07:b0:923:e204:c27f
 with SMTP id 6a1803df08f44-92423bdbc1amr7989176d6.29.1797291727967; Mon, 14
 Dec 2026 15:42:07 -0800 (PST)
Date: Mon, 14 Dec 2026 23:42:01 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234204.3449583-1-jmoroni@google.com>
Subject: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset before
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
X-Spam-Status: No, score=-21.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

Changes in v3:
 - Call idpf_ptp_release() before triggering the reset so PTP MMIO
   accesses and the PTP aux worker do not keep running across reset or
   after a reset timeout (Sashiko).
 - Document the device_lock() trade-off for a manual unbind of irdma
   during a reset in the commit messages of patches 1 and 2, and the
   dependency on "idpf: wait for the reset completed state in
   idpf_check_reset_complete()" in patch 1.
 - Rebased onto the current dev-queue.

Changes in v2:
 - idpf sends WARN_REMOVE from idpf_remove() and idpf_shutdown(),
   and irdma stops waiting when it arrives. This removes a 30 second
   stall during idpf removal (Sashiko).
 - ig3rdma_core_remove() only cancels the wait if idpf has not
   started a reset. If irdma is unbound or unloaded during a reset,
   the removal now waits for the timeout instead of releasing memory
   while the hardware may still be running (Sashiko).
 - Rebased onto the current dev-queue.

v2: https://lore.kernel.org/r/20261212022755.747945-1-jmoroni@google.com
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
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 23 +++++--
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 +++
 include/linux/net/intel/iidc_rdma.h         |  2 +
 10 files changed, 132 insertions(+), 12 deletions(-)


base-commit: 41ffdc2844dc074a47274435a23fed9393638387
-- 
2.56.1.987.g2ec0ab4260-goog

