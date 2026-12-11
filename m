Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35A3606A329
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 01:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1ARp1Q2+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcNl402y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94E2580E28;
	Fri, 11 Dec 2026 01:21:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zqXnxVkyx-tf; Fri, 11 Dec 2026 01:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B8E9A80E1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796952090;
	b=DQTjqzhKIb+8r/MZ1NAiNFQM3v3PgxnRrV4IaMv0AftqTPyGkGqmCnNg90N2mwiyB8MC
	 4gBcsOHhqY1aWOy+Nflw2chwtleLbQiqOwU+RHm8PqUM1VPFIexxWS98rmwvzfnECdX0d
	 INFwJHmvGFDaRp9ILUiYcc0ftnPHOlPaia2OykIijvCqYbfu8PClQE9kis3GD8dn5Wi4F
	 He2AAk6HDQlZmu9qEpoxub0KO7jvWHithasPgIneKFMTpsPzdde08DANc8LBbWWjK7n71
	 SRBxJfYTrr+lliHevvEt1f4L8cuJ3PkDuA/VaB88OdZN2axFCCm+47vcyD/faF5peNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796952090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3CkYTk91AqNCfnUafvDvUleF1AymCNRoZIeJzHNUbpE=;
	b=rgzsycrUoZrFAL7VUl3jOZXD/Ydl7oQN0rHU6+HhLOLVMQ7cjLMiG9IzqX6VYzqtcBZk
	 ze2BQX1fX1Q+WJqkGvhkg/Y0TO4ilGQiVrgUQKLOMAVL8Z19tcsJ4aj4KsBg+uPE6qhvF
	 yOb6kkFGhDWlbrhdYrjqsY7+lTLYcRTqbcCNevf/5R0z9shhMYkX3dgVnDhmAU9LVi/5i
	 go9xW2vH43NGd6FBkSH7vPMDC6T4F1CBLqO7xQ3iWreS8VwPbMFiC4gjghRTuhvUSqeL9
	 D6wBtVOO5yl5endVcQATEvCC1l9PgFG7M14f+3ybhq4c8glbkoZrFnzteTAD5BM1GiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796952090;
	bh=3CkYTk91AqNCfnUafvDvUleF1AymCNRoZIeJzHNUbpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1ARp1Q2+U8yigoU9Z2kY6tnuPAIynBVquy779Gfgf7+E8A+xgY+GFr6OVXYB2MszR
	 yb59iqH3/7UrQYJBoC9IBIuLB65oD/bv2uxaJdyvE89CjFU8tC11aUUClq5PSifOso
	 8dOzVEgaPL1L5lp5NtOPyH7Tgg+EdkfuN8+xi25MIKWF5qCEidUE7DzNM4RtP4BY5P
	 VhYVxqM+qmlI00dltvlH2pncghx5nZaA7ZJuZvPSKcxHj7bNb9m6YapGNe2+9NDCcS
	 LmQxtqtUqrj3G9GQFyqmwxXDygC/JdFshCeGntSGS/pb254yLzGdRbSr+Bi4YWQp1l
	 f/ZXvb9IROErQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8E9A80E1A;
	Fri, 11 Dec 2026 01:21:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 551B5325
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4712540ACF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vFphvXtaigmI for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 01:21:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9706640AB5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LcNl402y
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9706640AB5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:28 +0000 (UTC)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso136928b3a.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796952087; x=1797556887; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3CkYTk91AqNCfnUafvDvUleF1AymCNRoZIeJzHNUbpE=;
 b=LcNl402yQJuIkM5lTA3YokNJgiD6WNifwablNVw6p+dtokVL1+bcEwbrlam4H6LZ2X
 W6iQP6lqqR0VZ2FYA+TAN/Psjg7gv/K0prVIbAGUsxwIR98NITwMZUQCtxskHN5o149E
 lYE4N38FiPfYU5iH4Rb3upK4ab+kZAQCToIq+9fdHC0Od2XM5kmbeT9FGCpYiSkKEL1n
 X1qbjfFpt5TzqW7ZPE3mnkYCsNwkMx4hplzP6Uq68/w7vUlaeElu8JpixJBNhdlO0fmW
 Tr+ax1WIACkYu09aiRg0z/FzuUviINpvERehFSY23UTleLDFDRwhFiF6vnLv70aREfTO
 SQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796952087; x=1797556887;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3CkYTk91AqNCfnUafvDvUleF1AymCNRoZIeJzHNUbpE=;
 b=D8SkUnToRYTFtZMSIX2hFFrBnjM/2EB8P177/KjFnO9Hj9I3thasMFmO145Kr1KaSr
 laNfm1ZZsEkh+EoACH6B849XVfLUBt6A0pEaewcoeplKZul6MpQQYbuP3s6QSKSOefrA
 2kxmtbxKfIWLO+59zp3Mik+n+C5zKW+HnOxznyn28MMJF7AoWx67qoyX+/rcFw83wrRC
 e16IsAZmrueHsn48N+DXX/wYNL8lHxPUgkmc40+wIEBYZK+WiC04c9bWKzcuz4g8OAqc
 EkIvwcOv5lrx3U8HwrWiNoQYm5Lnx6heh9Xtxs/Z+hkbHetxYCm0EAI/gfy44w/1ThOC
 zkTw==
X-Gm-Message-State: AB4q+uFaBEcXaWvDZWiO2iQ0QUWunS/1cR8/ta8WqVlTHFDF0ZL0G2ax
 5jxFEAZ2kCd9ESVdtGlyb6xHfG4GnBKfvSaSYDMJSxKq+BBHHQtxGbAwaR4t6GQ+
X-Gm-Gg: AZFdTZfgvsv/ac22greW4Jza4PW1Z554pMhcYaAUR4Pau/Lg7Py/0Uj4FElMyLT8AVh
 X9fOeg/4Fq/AAouuJ/cLysOSw4QLJSru222cEGMIJFz4qifgeoZiL0QpZP3ZPm3NkqIzTCoBP/K
 3RG59oEidG1FK+MEX5fJJT6Voj77X5sHTPc54jEOelumcURmDPT3tnS7pQpOpl0mYw1jMYLUvYP
 BzlNSfJ7k5n2A4h3iWdZyPmffMm6ISvAC1+jLoFefct059fTAl7lXNFlQzv85fS3Yx37YX6/hew
 Wsuf3s8pqEIYtiCaXkxbioLMuah7sZOOugk+nLHXkwDS1jN29QQfjUatiRgQpVelF0zQGczL9uJ
 XHaArxCNuHQlb2NsrhzR8XYak4vBJMfKpyeHDtuYwb/U2FwZvzjy2o+aKfzypbiZhl4Br+mQIhP
 S8Fw/a+meowV1U3icLt6uxvwEBEzBGWLO2jg6THL2AlR7hdVR/S2jkI2y25R+qaMAQmcB1fnTAZ
 DRUKZNdA9FzwUjFibkzhshXWakr0L5Qeic8mkCrjuAnXjB7GFbjUNg+uA0AwlyZj92GBhzE/5zD
 msF9vl1a8VA75SlMTIZWk/+VWfKY0eGb2swkSUt251y+rI/r4KgS1s+5lW2flYHDFOC0rkEeQ1o
 =
X-Received: by 2002:a17:90b:1cc3:b0:3b5:29e:11b3 with SMTP id
 98e67ed59e1d1-3b8ba8626d8mr658262a91.61.1796952087494; 
 Thu, 10 Dec 2026 17:21:27 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b90e89a9sm804862a91.0.2026.12.10.17.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 17:21:27 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sasha.neftin@intel.com,
 =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net v2 1/2] igc: restore hw_addr on resume after a failed
 register read
Date: Fri, 11 Dec 2026 09:20:56 +0800
Message-ID: <20261211012057.3209941-2-fxgsell@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When igc_rd32() reads all-ones from a register it assumes the PCIe link
is gone, sets hw->hw_addr to NULL and detaches the netdev. From then on
rd32() returns ~0 and wr32() is a no-op. Only igc_io_slot_reset() puts
hw_addr back, so recovery depends on AER reporting the error.

__igc_resume() restores PCI config space, resets the MAC and calls
netif_device_attach(), but leaves hw_addr NULL. After a suspend/resume
cycle the interface is attached again while every register read still
returns all-ones. The driver then reports a link derived from the bogus
STATUS and CTRL values and runs into a Tx hang:

  eno1: PCIe link lost, device now detached
  igc: Failed to read reg 0xc030!
  ... suspend / resume ...
  eno1: NIC Link is Up 2500 Mbps Full Duplex, Flow Control: RX/TX
  eno1: NIC Link is Down
  eno1: CTRL            ffffffff
  eno1: STATUS          ffffffff
  eno1: Reset adapter

The WARN shows pci_device_is_present() was true when the read failed, so
the device was still on the bus. The only way out is to remove and
rescan the device.

Restore hw_addr once the device is enabled again, at the same point
igc_io_slot_reset() does. If the device is really gone, the next
register read detaches it again.

Seen on an I225-V (rev 03) behind an AMD 600 series chipset switch, which
loses MMIO access roughly once a week without any AER report.

Written with the help of an AI coding assistant (Claude Opus 5.5),
which found the bug and drafted the patch and this message; reproduced
and tested on the hardware by me.

Fixes: 9513d2a5dc7f ("igc: Add legacy power management support")
Signed-off-by: François-Xavier Gsell <fxgsell@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..da96dbc57535 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -7556,6 +7556,9 @@ static int __igc_resume(struct device *dev, bool rpm)
 	}
 	pci_set_master(pdev);
 
+	/* A failed register read may have cleared hw_addr. */
+	WRITE_ONCE(hw->hw_addr, adapter->io_addr);
+
 	pci_enable_wake(pdev, PCI_D3hot, 0);
 	pci_enable_wake(pdev, PCI_D3cold, 0);
 
-- 
2.56.1

