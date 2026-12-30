Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE9C606A683
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 15:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=T559prte;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eWfCeYd7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 980E1403FF;
	Wed, 30 Dec 2026 15:29:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UhGR_pYh7_vy; Wed, 30 Dec 2026 15:29:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F3842404E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798644568;
	b=s8/3EuYDahuZA+G6sE+qrCBoz19AzaTByyovurkK+Mfh0ysrSqZ4NsM5WrbwSY86PfBw
	 iAmAId5CNL72X/7UeT+06Z992Wwyjm8z3MJwv//2or4ntMhUU7bpjTWk5sYGooJra3gNP
	 6IhBDos8yzbnXrhRITv0aFgHxt/yIdcVRksAamfoxFcLyMw+/kZC0wz/Elc/hDIHwyl+k
	 9316j0iPmMeAHx5Y3kSy8RiUcfl6FXB4c0omIGERGiv+m5gHVx9Qp/X2cCuc8LB2cHegM
	 +KfvgDCqP68ZR3j7xBVNM82uSwiL8CP4W1dRKE9if9f/Zx48+w/rnLD/lOXyO8RtUQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798644568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EVGhVCBJ11kKWgjNejtKPVrbZwBeH6kNMf7v4e0ZqFw=;
	b=DiSsL1ZY+TQ2EJK7V0zCdeuDo74AfZYgoLSSNS5CdnezpFOoIrd3EjpvJsoLDAikoEiZ
	 zNC1mY/EiA2G0w/zIz61+fjnV2WPGf6454ouH6OUY1TyZemSKLtYaWgnrPOEfYwVZBDHy
	 dGf6SxRlIjbR59TnR9SXpFoZF8M9X2dwOSH2RlfjAQX6jNGdRw3uyBDUm8douAsVHcHZc
	 Sra9Jft/e5XMdDZSzHBAJQHalc1Ih54VvPrcqWfhW3OFc9f1ooafrbf72//XqG30j7AVd
	 JUJpdMP6IGCXYBeCDtorB53ckY6325aHoDcP8InFf5YY8/AY0QxWe3gKXKoj5EypCcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798644568;
	bh=EVGhVCBJ11kKWgjNejtKPVrbZwBeH6kNMf7v4e0ZqFw=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T559prte1TyDzj7B+9TxDA5ZG9yOl7vf9+GsQmQyZiMbdt+cfArKOe5j3THI+mBOO
	 sgco/54NIHQzaDLbfbQOPRC0BgmI9HSfYKyRNdx9uc3mkBJjBYYLSomPchB3qIM81/
	 9PAVrxWut7/ymnqBZSWdpK4dQ/mf6cq25O1NwlWGnGZwPmtWtCyDwTQzkBotSz0og4
	 jzExnUunW9UOTFbxtFz12mamIBnQki30mR/EXE1Vr8uk2XiQuz0K9xWFouGhzFLu8i
	 JEOuW8UWfafhfnSNGEPz2cz/fGK36HzAUfc/mcy27fKZPh0GLAMw0P8f77Crwq3Lgu
	 AP3seKbPp088g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3842404E8;
	Wed, 30 Dec 2026 15:29:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 39491D7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1EF708069D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O5cQ1X87AV9Z for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 08:16:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E84AF806A4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com;
 envelope-from=35l00awqkd5mjl1f3bb381.zb95ag18-j5e10-8xa85fgf.bfhbf8.be3@flex--wyes.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=eWfCeYd7
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com
 [IPv6:2607:f8b0:4864:20::1045])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E84AF806A4
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:37 +0000 (UTC)
Received: by mail-pj1-x1045.google.com with SMTP id
 98e67ed59e1d1-3bc6bf3c93bso2602121a91.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798618597; x=1799223397; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EVGhVCBJ11kKWgjNejtKPVrbZwBeH6kNMf7v4e0ZqFw=;
 b=eWfCeYd74/pevlKrprPeRfDLJb6xiOS0Dag5O0D913QTDYBNVx3I25O5mUKQ/UM3RQ
 /29Z4EQjODixhlgJoCX+NVjsg+0hAvKP0xyDtXlD9brSYcL18SIu9z1bPKifgEeUG9Cq
 Vy/Y22+NaFvpZXaR/2Pnwh5qGSdtg++Sz8IEd+I3dWiUOlXfm4gxdWtU13R1LtXcQLMd
 8N/ObBvtVIVyCMKwo9pV+nn0TCLiqQKKUFY78gTgwPeRJIu0DDHOOsospcoh2Stp7mUj
 Ji2GTjHkRxTpKPhb+wdUAtZFarTn3z6T3RKM4U++iagzeEQlyHJ5WHAQPXYZWDV2IJ3V
 SkSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798618597; x=1799223397;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EVGhVCBJ11kKWgjNejtKPVrbZwBeH6kNMf7v4e0ZqFw=;
 b=uEaCVmpMawUcxUPqP26u7LVz9hltEbxLAyIoFe49lyTWnWi4F/3f8+Ku42oUJtoYkT
 g23MTisjSOw4kiJlQ8sNuuTx45fh1ibm5vajwSD5eQROvXZvsIxzAWAn1ArlcO9wrWpS
 P2mXOSGZtze2rW1VkUE1LZmJ0ZIj/VH6rutmZueL1c5xexTYdta+ArVGNbLcvfOQre0o
 voDF7O4jmvdixe+Ahf24t10s0bht9skwimG1M/6AfS/dXJ3ie+DkgoId0VJqEwhHY9I5
 Bc+bB4UriuhAtPc/ecHFN1irnHIW3nXRh0/0Xy+/tKFC4+KMzlonIBxE5YSqMiKPMM8q
 Of+w==
X-Forwarded-Encrypted: i=1;
 AL+hErGiB6azDAIJVH950rAVIawWZ5BeeI7o99H8Tyah2fnG7/lvQMksrXLtOUN6/XP8oba8WxsVjfou8fhxwKNkGZE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFMFdLpDnioZGvrnwZu8uwTW+QjPuAUMe7Rs5dJyXJCrZcwLZGU
 1CuvUf2CD8YGHAfpzWHM3KVphPuoK78xdkybu5gBnzYCkEKwyCasfOIOjmRClCoM2oXmKlWcLw=
 =
X-Received: from pjbch18.prod.google.com ([2002:a17:90a:f412:b0:3b4:33e:4471])
 (user=wyes job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a8e:b0:3bb:96e5:4cc4
 with SMTP id 98e67ed59e1d1-3bbbb4a0461mr21328816a91.22.1798618596379; Wed, 30
 Dec 2026 00:16:36 -0800 (PST)
Date: Wed, 30 Dec 2026 13:46:11 +0530
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230081613.661621-1-wyes@google.com>
Subject: [PATCH net 0/2] idpf: fix RDMA auxiliary device teardown ordering and
 races
From: Wyes Karny <wyes@google.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 intel-wired-lan@lists.osuosl.org, jacob.e.keller@intel.com, 
 tatyana.e.nikolova@intel.com, jmoroni@google.com
Cc: netdev@vger.kernel.org, emil.s.tantilov@intel.com, 
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, joshua.a.hay@intel.com, 
 madhu.chittim@intel.com, brianvv@google.com, praan@google.com, 
 Wyes Karny <wyes@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 30 Dec 2026 15:29:26 +0000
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for the interaction between idpf and the RDMA (irdma) auxiliary
devices.

Patch 1 serializes plugging and unplugging the RDMA vport auxiliary
device with MTU change events. Unbinding the RDMA core driver and then
changing the MTU dereferenced a NULL adev, and a concurrent unbind could
lead to a use-after-free. It adds adapter->vdev_lock, similar to
adev_mutex in ice, and resends the MTU event once the device is
published, so a change made during the RDMA driver's probe is not lost.

Patch 2 removes the RDMA core auxiliary device before the vports are
torn down. Otherwise the RDMA driver releases the PF's HMC function
after the primary vport is gone, the control plane rejects it, and irdma
fails to probe on the PF after every other kexec.

Both were tested on an Intel IPU (8086:1452) with a v6.18-based kernel;
see the individual changelogs.

AI assistance: the races fixed in patch 1 beyond the sequential case
were reported by the Sashiko AI review tool.

Wyes Karny (2):
  idpf: serialize RDMA vport aux device unplug with MTU events
  idpf: remove the RDMA core aux device before tearing down vports

 drivers/net/ethernet/intel/idpf/idpf.h        |  8 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c    | 92 +++++++++++++------
 drivers/net/ethernet/intel/idpf/idpf_lib.c    |  6 +-
 drivers/net/ethernet/intel/idpf/idpf_main.c   |  2 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  9 +-
 5 files changed, 85 insertions(+), 32 deletions(-)


base-commit: a786e9f71866ac875e994e166e555e1da57042c4
-- 
2.98.0.rc2.307.g244b56dba8-goog

