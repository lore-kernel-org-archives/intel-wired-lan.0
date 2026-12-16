Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3110260A382A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LYs2a8TS;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxdOd9qC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1348140F06;
	Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OKci6iHV2n6Y; Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7692C40EE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416626;
	b=CdZzMFs5uJGjk/foLb2AgBeHrgfoCxPhfVzAKzdUsKlkO9rJU2b8Js0lZ0Fc4dnODlvK
	 +hb3feQR0J3KA7cuAvnrfT9YP27bkGXeicJ4xA7K63EbpSe128ib7digN853HhgzrAGAD
	 Aa5pUHwP6PJQyCX/+9uD0vuw30ATqu0QN+JdJXTx4/N99U+JxTp5ClHRDKYZXJzq0nrxq
	 ONimk6Cxl6MTyy/zbtrUrbWORbWpBtV6QhI+ZzvMfm6iIRTZ79p7X1uENW7aogLlTAl0Q
	 jmLLxWpmsZuy5O+k404ovbkqvod/tYHlf7JHXBdg0lDM4advZNUpl0OV6mzj65c4tlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
	b=SXfIA/vFvwgZaJxPJdNG9R89apBt9tRq5Fnh+ApGbQ4qSgTuJhVqbdqdeNxA9AGc5o7Q
	 3hSze6T0Dg6BJgekwRJ/zabqbpHgYGqqcaULHnVvzb/QHJauM9XV7uBi/ih14ykUYgLeq
	 Mncf8EfVRnJ6k680mJ2mkOmAKFWD+ZJ8XW/5BHlg/7vNHdc8yxz/qyYClmCB8s92GZK5Y
	 /GTrazrras1nCMFXOhfNQSkCigXCpuz+nSV1Y9ED7xEEALHVHwiQhVNxrG54Fxqg8LLlh
	 pwRnaNENBfGFAQQdN1v7fh4iVAzbl1fDmR6eAVz8tE0RkGwP8D/zUDUkFz8Lh8hL6aA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416626;
	bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LYs2a8TSjPSlGbUFg3B0jdHvEyHfGcAUsN2CRobM4NkgRp7r3ATP0X+SpEG/kTyG2
	 3YgcBmk7UnbuMrMkC8FrX7TQdXcQSVZL9sTfvQoNSyNU7J7rmWrr+ZL5YMSYgDU22C
	 L1xfi0/g1tLYco4Gca7rPFIg9wXAJoxLQevacPzHDVcZtf8HVpVQ88GCMxN2nxSQcM
	 pVpZ2MFhJ4W63ey6Kkjw8ZVZybcC27AKfgA+3aQfMZoe/82V6NfeGO1SEf2rGbXkCI
	 xoKbZau7+ShRwXoJFW4gEbjqEpOwe20cGUKeFSCzRXjfraIwUvqt8V/lkNKrB51TX/
	 54mYYHhlDYgew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7692C40EE6;
	Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 08C3B1BF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0673360DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tf3TQl35igC1 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 17809605E3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::747"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::747; helo=mail-qk1-x747.google.com;
 envelope-from=3rwyiawukd2quvcpkiqqing.eqokpvgn-yktgf-ncpnkuvu.quwqun.qti@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=fxdOd9qC
Received: from mail-qk1-x747.google.com (mail-qk1-x747.google.com
 [IPv6:2607:f8b0:4864:20::747])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 17809605E3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
Received: by mail-qk1-x747.google.com with SMTP id
 af79cd13be357-94b075c37beso318906185a.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416621; x=1798021421; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
 b=fxdOd9qCkU84p13mLUpRIs1ebc91Ox43hSXUJ7RUH9Dn2U/PuLSlamuEjRTg4v2H6r
 bz2zHaABSAzJGDvRq9L+kIsh5sLEP2C1NCFc0JdHmqL14yru19ThlDSQrmoOkNyp79qX
 cpBaYq25CXELV3sle4pKocq8BZBUny2w2YHID788a6wykmcUkS7HBOQsxJXbJzxWY7y7
 mJ7id4nmvFASxUTmiLknOvaQ/i1PFNp14pyTouzUjQBqpwRhAAnGSwDwO0m0AFm6f3jG
 GBlcY6se6dyoqU4lvH8LXDcWU5bcUbcqUtFRk2fjgFbQkVB0REWMSPcw1owZIuH027kU
 SyBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416621; x=1798021421;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
 b=z91s7pW2nip6PKZV+g81ZzGsOU9DJj8AcQr7bNdJ9tMf81BPzYjw3741w3JY/wGnFx
 vWow8XSOQ0PNbzCZJXj0a4Z1LWzOjrPLayPhYSl+asoayk2MsFClHRSPLCaArc+JcCFd
 5JnueIx1F4Vd0nqa90rQLAvqpKJhEGwdQ+v8WrfiFcrfSkpZP2wVoJw13h2GgeNYiE4N
 8oTOtTQ012Q22e/gINkRsbgxk0HD9Eg9iccHmaXFN9dFRljNDq7lYOHExGFcPilUc10c
 nSiP6muSBhbjpuTvSAuw9Ke+BTGXW4Jqxvj42cHTZEtmNTOVWxcH9bIGEjZfX0mHMSKI
 DF0g==
X-Forwarded-Encrypted: i=1;
 AL+hErHYsqkEAoz3B60ZTko/29MBP94GVe6EL33IBKVmARNicXpJPtShv7HWlbqm1nygYNrbM1nmwiU9Tkl4ZtXKfAU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHpOpVunYEeTY7SQPxl71VXX38Ry/ld7+eBT23yHGjMWMsKp1zt
 tDkfakKyyfZZyRq+I0uLBOWieHc8Ea2KDidCYomqCrJOYzOIR5Tncc/ofwiG4I+I8/69o2cd+cN
 PQA==
X-Received: from qvbdu8.prod.google.com ([2002:a05:6214:9a8:b0:924:28cf:e289])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:251a:b0:560:2bdb:187
 with SMTP id d75a77b69052e-5603dde1a34mr34347531cf.41.1797416621195; Wed, 16
 Dec 2026 02:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:20 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-4-stani@google.com>
Subject: [PATCH iwl-next v2 03/14] idpf: make the mailbox workqueue visible in
 sysfs
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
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

Add WQ_SYSFS to the mailbox workqueue: the workqueue attributes are then
exported in /sys/devices/virtual/workqueue/, e.g. to inspect or change
the CPU mask and the nice level of the mailbox workqueue while debugging
mailbox latency. This is one of those cases where, when the need arises,
we wish we had that flag enabled, see https://lwn.net/Articles/967016/.
The PSP workqueue added later in this series sets it too.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index c855572c5315..566d5804c8c1 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -319,7 +319,8 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_serv_wq_alloc;
 	}
 
-	adapter->mbx_wq = alloc_workqueue("%s-%s-mbx", WQ_UNBOUND | WQ_HIGHPRI,
+	adapter->mbx_wq = alloc_workqueue("%s-%s-mbx",
+					  WQ_UNBOUND | WQ_HIGHPRI | WQ_SYSFS,
 					  0, dev_driver_string(dev),
 					  dev_name(dev));
 	if (!adapter->mbx_wq) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

