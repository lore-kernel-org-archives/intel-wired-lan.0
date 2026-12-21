Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AED606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 19:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5EZOMgBA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BbbKHwiB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8449B605E6;
	Mon, 21 Dec 2026 19:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s9FkjSaNKE09; Mon, 21 Dec 2026 19:46:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 991AE605E8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797882389;
	b=pJ5Bo4v1X+CPtlQAjhjCww4PKhEZre7NvjtazbVwVAbe/Mc55dJzi2iFpZO+2VZFbUfV
	 JGlGpDwQULoEt0hkNn+WuBJlLF4djAsc+FZihz1mj+y93XOKm6avSvH60wfZaILZwvISw
	 vFPW5Iq1Uc3M/7JYOi56XiUVZRBLgfWtoKkjwmJBdf7lmwunpCnZtcYufpBllb+YaKFQT
	 uMCpf/mjzDJIMUdxyIA07RGH9UJmXPeWaoZY5SjsvCE8F76RXOSBEUVYITZOd+ktvAMR9
	 b3YbsnI0yM3LLz/+9Dvt8JZzoOpoH0SOF2VsAUZAujp+Es1gdX46sfmLjxao6/33t0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mwugsF4vdthqN/vA2Yb9JZjT050yyL/2F5BvDNxzuOE=;
	b=EyvQwFDRFTGuT//hkESBePlRYlOeYog2fp8yNi6h9ZqmvkhHFajQVTnb44xN5yEOrw2h
	 grz7LUIXHc9HGSUoRq5wJIo9oSMGSiLAbWqLEufbNWYu9HIUvrIJ9esMyOqbnxo7b/+mA
	 BAZctbnLQth3ZTFvoP6MfCRy0EMBYoSca3ddet+9rmwZBZM1oxj2mu6tWzLv+xT5nEA9U
	 DDG7PxC1DnA8VFEI7rMkO7IL9qhhQV+ZtGQdbsgmRJO33lVZE0w0YiFKVGWmm/5B7MFXx
	 zaJDgt91YTtae9WSUaFPixaIppJmIaAOWIxcPbkmtqlx3gcrC7bFy/cG/8SqdmEUgJQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BbbKHwiB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797882389;
	bh=mwugsF4vdthqN/vA2Yb9JZjT050yyL/2F5BvDNxzuOE=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=5EZOMgBA7EBQ8KaJtF14rc06FiWzP9m9NwwHVwY8khYSUMgYEGBbzCRIAkm1LkhtD
	 SsKYYH0VL0jvD7gO3rR03mgBLnM/U+OV3wTVpfiajd4MdycdRHclsG5t/XtlA7Xx/M
	 YtfFOBXlyFKabt04qXaAxcBheeNB0HwFar1S3dn/mo0uQTutagi3iufQd/ijK9cfJY
	 sy7qpLROGm5YSQa+/5vikzaKwajpBYMQM3m2iptJ9rTSnda+we9ALQJu51jxbthJ4V
	 BqKPKi/n7vOaTgOKRuFtv8kdXVTUZxfNyewIGbdBJo3H0/vBS2f/ow/OgS/2lcFv/F
	 hlIMFPQ7flBYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 991AE605E8;
	Mon, 21 Dec 2026 19:46:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6824F6C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:46:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E18C605E8
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:46:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k4TWjXVXOBJk for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 19:46:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4176A605E6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::247"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::247; helo=mail-oi1-x247.google.com;
 envelope-from=3eyipawckdxw3ja2fnn8gg8d6.4geafl6d-oaj65-d2fdaklk.gkmgkd.gj8@flex--brianvv.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=BbbKHwiB
Received: from mail-oi1-x247.google.com (mail-oi1-x247.google.com
 [IPv6:2607:f8b0:4864:20::247])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4176A605E6
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:46:26 +0000 (UTC)
Received: by mail-oi1-x247.google.com with SMTP id
 5614622812f47-5804260511fso18513b6e.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 11:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797882386; x=1798487186; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mwugsF4vdthqN/vA2Yb9JZjT050yyL/2F5BvDNxzuOE=;
 b=BbbKHwiBwv/SZ91gHodP8xVTctt61zT3P8OMUA6+/ak/0aL+ElN9d8lTPXsRviZ5xn
 g0x3B1SzXuTfbB2Q+WyVXvSMGIS+z+vYFvlf7mfh0KbpPlEnc1w7YGhyB4l8jffwU+AO
 4z3Q70xYub/mV5kFRCOS6/ATARw6hZcr4nzzPPfYrrATTkupHZXMmROSz++t/3TDxHVc
 zleb8MlD4TmDOa7dFm2POut+ctnciFENnmGTd1cn6ly8S5eMqr2KxXkfHrbxXKMWic3R
 Kl9pF3u5bnw3C0eiTDokz9TOCktQJPJhIW9TUZxSPLqWNuqR1Grc8qUkywX5gHsgaHWS
 4oMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797882386; x=1798487186;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mwugsF4vdthqN/vA2Yb9JZjT050yyL/2F5BvDNxzuOE=;
 b=r7Y+BURO1WB1GJXRXGPJI6T6kSa3X722/5wADiVZ21CmwK95P3Cei45KAM+nlYqkgR
 Dm0sS/xfiAN4BrulzZQrfjZ+VKQnaSpvh31wGIfowrSxG8Rx66XcIDFy0qCLYbH16xc0
 ZbeYgY2JwJXzRUqB/ZxNtufkfzkKML4Z6aeo8FSCcj6T4NVhbs/9IWqlIKPQg5x+Egmh
 uW53231Rf9YZ3uCKhGhronNRFEeW/iozkXqfeSRHvp0Q1+kIXpY5nbFk4uOD2Nx3AmWu
 czyfaWwOljxt4MPKo7RPxiuMVdIPn5DtMV68/qHassYB1l9LvPDBqiVtBmQKlVQy8r2b
 uSBg==
X-Forwarded-Encrypted: i=1;
 AL+hErGvUgBem6fYsFFRLIAlrefZ1JQpdBxDtqIQdmNXTbLE8VhJkmGa2jx3/OdU99ize+0kpsPrUZzsm6DiVPd9TFE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uH0S5GtI3CT/Zy1YtwyA4Qt2buz478KjYkyNeXgmYeh0agHkG2Y
 X9QY9bcX6y+IvveDXrE9w/f42nGzi1PWxJh2yyQlnZwDYJzFFatbAugkiamUTSgsAtLZrcyYHTd
 IJNl2enkL4A==
X-Received: from ilben3-n1.prod.google.com
 ([2002:a05:6e02:5103:10b0:555:6530:e88b])
 (user=brianvv job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:538d:b0:587:322c:e3e5
 with SMTP id 5614622812f47-587322ce7damr4286029b6e.4.1797882385734; Mon, 21
 Dec 2026 11:46:25 -0800 (PST)
Date: Mon, 21 Dec 2026 19:46:22 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221194622.948378-1-brianvv@google.com>
Subject: [PATCH net v3] idpf: wait for the reset completed state in
 idpf_check_reset_complete()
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
 Emil Tantilov <emil.s.tantilov@intel.com>, Brian Vazquez <brianvv@google.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Samuel Salin <Samuel.salin@intel.com>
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
X-Spam-Status: No, score=-32.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PFGEN_RSTAT[1:0] / VFGEN_RSTAT[1:0] (PFR_STATE / VFR_STATE) encode the
function reset progress as a 2-bit state, not a flag. From the IDPF
specification [1], "PF Reset Status - PFGEN_RSTAT":

  00b - reset in progress
  01b - reset completed, written by the control plane
  10b - function active, written by the control plane once the function
        has completed VIRTCHNL2_OP_VERSION
  11b - reserved

The "Function Level Reset" chapter of the same document has the driver
poll the register until it reads 01b before re-initializing.

idpf_check_reset_complete() tests (reg_val & rstat_m) as a boolean, with
rstat_m = GENMASK(1, 0), so any non-zero state is taken as "completed",
although only 01b carries that meaning.

That only works if hardware moves the field to 00b as soon as the reset
is triggered. On the Intel IPU E2100 (8086:1452) it does not: PFSWR
transitions PFR_STATE to 00b only when the field currently reads 01b.
When the function is active (10b) the field keeps its value until the
control plane finishes the reset and writes 01b, which takes a few
hundred milliseconds.

Consequently, on a hard reset of an active function
(IDPF_HR_FUNC_RESET) the first poll sees 10b, returns immediately, the
driver re-creates the mailbox and sends VIRTCHNL2_OP_VERSION while the
reset is still being processed. The control plane tears the mailbox
down underneath it, VERSION is never answered, and the driver sits in a
60 second virtchnl timeout (-ETIME) before going through a second hard
reset which then succeeds.

An FLR on an active PF is enough to reproduce it:

  # echo 1 > /sys/bus/pci/devices/0000:01:00.0/reset

  [  299.685030] idpf 0000:01:00.0: HW reset detected
  [  299.715710] idpf 0000:01:00.0: Device HW Reset initiated
  [  362.916087] idpf 0000:01:00.0: Device HW Reset initiated
  [  364.318246] eth0: (slave eth1): link status definitely up, ...

Nothing is logged during the 63 seconds; the timeout is silent on this
path.

Make idpf_check_reset_complete() wait for the state to be exactly 01b.
This is the stricter reading of the register definition and it does not
depend on how the field got to its current value: functions that are
still in progress (00b) or active (10b) keep polling until the control
plane reports completion.

With the change the same FLR results in a single reset and the link is
back after 1.5 seconds:

  [  206.856635] idpf 0000:01:00.0: HW reset detected
  [  206.887106] idpf 0000:01:00.0: Device HW Reset initiated
  [  208.368721] eth0: (slave eth1): link status definitely up, ...

[1]
https://github.com/oasis-tcs/idpf-specification/blob/main/idpf_specification.md

Fixes: 8077c727561a ("idpf: add controlq init and reset checks")
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
Reviewed-by: Li Li <boolli@google.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Brian Vazquez <brianvv@google.com>
---
v3: retarget to net (was iwl-net); collect Reviewed-by/Tested-by. No code
    change.
v2: https://lore.kernel.org/intel-wired-lan/20261009181553.582029-1-brianvv@google.com/
    reference the IDPF spec, name the device and add an FLR reproducer
    with before/after (Paul); collect Reviewed-by tags. No code change.

 drivers/net/ethernet/intel/idpf/idpf.h     | 2 ++
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index c2631ac35a8b..98adaed4d3a2 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -166,6 +166,8 @@ struct idpf_netdev_priv {
 	spinlock_t stats_lock;
 };
 
+#define IDPF_RSTAT_COMPLETE		0x01
+
 /**
  * struct idpf_reset_reg - Reset register offsets/masks
  * @rstat: Reset status register
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index bf59d63bb7ec..a07b2a771d58 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1898,7 +1898,8 @@ static int idpf_check_reset_complete(struct idpf_adapter *adapter,
 		 * register for us yet and 0xFFFFFFFF is not a valid value for
 		 * the register, so treat that as invalid.
 		 */
-		if (reg_val != 0xFFFFFFFF && (reg_val & reset_reg->rstat_m))
+		if (reg_val != 0xFFFFFFFF &&
+		    (reg_val & reset_reg->rstat_m) == IDPF_RSTAT_COMPLETE)
 			return 0;
 
 		usleep_range(5000, 10000);
-- 
2.98.0.rc2.307.g244b56dba8-goog

