Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF0F606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 01:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pPnyBdaG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPojott6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C165605D7;
	Fri, 11 Dec 2026 01:21:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0sukH4HD2bvg; Fri, 11 Dec 2026 01:21:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D37A06064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796952093;
	b=mMd/aBCHs72Ef8FUQl8hxE9cFjPTQntsxMwgQMx2L4/1zIVm6cC0cridyukLSAPHla8h
	 1SB9R3bV+sP5VxmkLCRAtLzxb0XNHeEFKrhFMaNxa0CbqhtlDWetYPK5RXLY+3O5XUZx1
	 ipgmqm5bhLs0wvprqQwkarNTdHg1xuRkJCzHdKlPrGs2oQuPmlmEQUZAC21hz4CUHUnKX
	 4IzaU7bc6UeTDxyc/7GmpThlmaf6VigetERBdkfZ0Fmf5fVP4fIizB4ZNJCDvn0laZm5U
	 rm9+z2dil46hQVz7M8tXHLyzj7oKyZb7aNIuRA1V6Rt0o37AzKP3cNB+PWc8ixu84NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796952093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K3GxM3k4iEj35z/GONPBW659uEgwBgPDdyetx9eJqnQ=;
	b=J62YQvXdch1BJ2/ofe3uDJK1H9dCoLLB0r8eOLxVZvzuqMx/PvzZ8gePQQC6DBGMXigL
	 uVojp4seMfM6BEihmsknkOJSfqKsbLkxlHY7EK+IjSnqSehTaKrTF048foAYploxKx3G0
	 v4RkJ7ZI50Q1CDC1wjXNzIFuo923MeDBn4hrNVL0xbftZ0xnnt8t2E4scA0og6jUQU3C+
	 kmjPxhbAl/6RsAOah+Wcaaw6uICxddJI3vazWPrzCZmpXqtE81Y+NDS6TVaxsdcaFp7ov
	 fg90JiZgk7C9QBMjOvOC6xIV04savowzsWFl46C0T3Ds3tJO5YO/5Rmh4AWI3OSdl5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPojott6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796952093;
	bh=K3GxM3k4iEj35z/GONPBW659uEgwBgPDdyetx9eJqnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pPnyBdaGg8hAdLI4Bl3n0ZfjQF1pXpEaATTvo3oujIDpXq7p89wzqGszWg+TV7NgY
	 tqSZ8O0nHgmAu4g5Kp+HozfhvRCxFs8M89AscjZDr1M4nxONUICWxXSk40zO4rfGGb
	 Ng45f4oz08ynPaMUSC/rxL0aDvkhV8QLzYN89sLAk+S8wKiLqCxKWuJ8ZUD23XMLg1
	 FPRXq+tuNcGTm77eYydX0Xe9c8JG2Vtp2lx7doaZlyjDG31FCz3JQWRt72Hlf80sAc
	 vIW0ABsEQHnPsx+yOSgFGLLBEj9iVntskTKf7qnhLSDf137Hfm/JmCGJLv5iwyRBeJ
	 4QC2xZpQ5GO/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D37A06064E;
	Fri, 11 Dec 2026 01:21:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 456232FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2BCA960670
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xkiVDUj3HOyL for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 01:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93D936066C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SPojott6
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 93D936066C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:31 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f04f61282dso1712035ad.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796952091; x=1797556891; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K3GxM3k4iEj35z/GONPBW659uEgwBgPDdyetx9eJqnQ=;
 b=SPojott6vm0NtRi2uu46xfv8Smlg4qDNOiDOn8flRIAh5W00s89ihpeTkSQYcENAyF
 22naPuH53HKOMn3w1eCvqJkiSaWG4KByiXrngbuXNbHWASpJfIXy3MEv1zK5C6BHfl3e
 0QQEIreiJlPhlV5fsoIkfEEfrdEMzPWY2GTo9QBF9V3l5VU+0zL3l9uVdeAlsoDImdc3
 b9mugPrU0T6JGMiolB+Sd+suD/E/i9mqlx3Gz37/Gw4lvhy2d3QuyRyUFvnGOsqfjWIa
 aEhtMy13bZmHdVSLCNYd/3memKfRm4yurWrMdq0oMfnogz4yCXDV0uk1XjWvwnj/LbIB
 fsag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796952091; x=1797556891;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K3GxM3k4iEj35z/GONPBW659uEgwBgPDdyetx9eJqnQ=;
 b=iziVRaTLpGOlPzEfqkeLoKRCDBcsv4LWY4zw597TLYBeRGsbofEoOzJmvrRI3ZNY1X
 FOBJxnqTwS5YNwFrTldOZ+RtpYY8JPgvZD/0xkzeoAeYWzI10y3mqfmFUgJ1qnpjpcQA
 s6meewSrMDqA1z/6jA+7dB6VO5z7gKPp4i6pp4RzphMb416BJrZdVvc034yuAR6em7bi
 dFSnD/qABNxZ2R6Hafp5DeO7aCJx8O3xkDm2DRlATmivG+HV/Wu1339xIQJXa4vEUp+L
 mixeQT+u2Tm3pHU5PdPCJphKKAR7eMdxFEdj5L23JT+k8kc4siBQ/dTkZyhr2WTEm3IB
 eDeQ==
X-Gm-Message-State: AB4q+uGThkkVKwpf1fpzq+VFn47+C5Bn210RdWuxD/RRk9ztfUZAaUWn
 Sr8+kpjzJalzThnwgSsIWYpHiBJ8zuEBAuBGA0GmLl1fz1PHqDnCl3iEKiUEhomV
X-Gm-Gg: AZFdTZdO20OKJ2KApvbu4Z/YVNAA/LvSArBSMPdWtUkih8/BEQ3zWu5jqefy72l/LZn
 ZP5XiI6sK+fl6fMJtMhmRHdb6j1Y9JERDOn7O6WINLd3oRQIAvnC+3uJkdYEoeiPEEHcF7iom+O
 Yyy5Cp/tj5Dj0KRyZwY+O9FfArMeCtcBnFfLNfKWvROHqeE5EBqQ0HP1pNsiefH/KOufnTtJnpx
 UA1Em37Mgw16oP6dfBhdo/VMMwtn6tQOXIXeso2zNvoojNg8W32eGq0zBUMUP4vAEFSQKq3eWjP
 sfpBDSEKxBemTP3SlHPFBsaii71d/leJJOUMLCyzPNRCloBsaJdsExE6PDsQZC2RbZ4TxDtl6ho
 zUjghunzri4TugRqhunKrg1Xl5vQt2J1cLDWmHKRWX44xPD4fR+LZ4rlS+0X5du9GLQxqfaMO7d
 z3GFuRHBL5aMA09SNgPitGz63QpcGtdlC0doA1AN9LgqGxhoTY33fedEF40FVFW4uHP6fkkWJKj
 gREa3dqcUEY06vs4Df+OrpDJlD7U6etIbCGaT88qbKNNXvnagnlbsZX9rsNqM1Jf8zm1OtixyLb
 aUj5XkFnzMBIqxHi+3tPFCyjNRuJNTksZkDV4JMK9r9Y89y3lEgiCIB+eWzz3cwQPm23JSlCJCu
 hpYt0acEcMQy87WWoIZZdsuMZX3PSwlAU61Ykwpgt5Q==
X-Received: by 2002:a17:90b:5685:b0:3b4:409:f173 with SMTP id
 98e67ed59e1d1-3b8ba42106dmr766399a91.5.1796952090540; 
 Thu, 10 Dec 2026 17:21:30 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b90e89a9sm804862a91.0.2026.12.10.17.21.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 17:21:30 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sasha.neftin@intel.com,
 =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net v2 2/2] igb: restore hw_addr on resume after a failed
 register read
Date: Fri, 11 Dec 2026 09:20:57 +0800
Message-ID: <20261211012057.3209941-3-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211012057.3209941-1-fxgsell@gmail.com>
References: <20261211012057.3209941-1-fxgsell@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb_rd32() sets hw->hw_addr to NULL when a register read returns
all-ones, after which every register access is a no-op. __igb_resume()
restores PCI state and re-attaches the netdev but never restores
hw_addr, so an adapter that saw a single failed read stays unusable
across suspend/resume while appearing attached. Only
igb_io_slot_reset() restores it today.

Restore hw_addr once the device is enabled again, at the same point
igb_io_slot_reset() does. igc has the same problem and gets the same
fix.

A similar change was discussed for igb in 2016, when a register read
during suspend triggered the detach, and was not merged because that
read was the real bug. Here the failure happens while the device is
running and powered, so there is no stray access to fix; the device
needs a path back once it is reachable again.

Written with the help of an AI coding assistant (Claude Opus 5.5),
which drafted the patch and this message. Compile-tested only.

Fixes: 22a8b2915998 ("igb: add register rd/wr for surprise removal")
Signed-off-by: François-Xavier Gsell <fxgsell@gmail.com>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..426254c6f71a 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -9615,6 +9615,9 @@ static int __igb_resume(struct device *dev, bool rpm)
 	}
 	pci_set_master(pdev);
 
+	/* A failed register read may have cleared hw_addr. */
+	WRITE_ONCE(hw->hw_addr, adapter->io_addr);
+
 	pci_enable_wake(pdev, PCI_D3hot, 0);
 	pci_enable_wake(pdev, PCI_D3cold, 0);
 
-- 
2.56.1

