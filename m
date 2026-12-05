Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E959606A332
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 11:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tcPIk3GA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQVPt/pl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35D906063E;
	Sat,  5 Dec 2026 11:37:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kHHSmWY3YePu; Sat,  5 Dec 2026 11:37:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F50B60658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796470660;
	b=PMaF1gcfG6GKtAGjgDtCDdhtpC1+7yNlBnvpblcAO8OHLRvCHiSPeyd502dIMcs/l0M1
	 1VnqqimpkM1/SCg4YEIyKHno6iNu61IuTDxVKdTX2orlhjSeJjOOWPKMBcvvHtKlN62nE
	 A5yN/q9KHSNVkyw5AlGQOR08dV5WgHFnV/B+tI2b2n3jAhfzBmPwWtKk7cjnauu5CVKd0
	 paS0/7O87Lqjp9vr2QiFtXoIUUCu6tpTiJJqxdRblbJa3llKXRAV8njMaUxh0kmpxgrSv
	 OwiRBBiUVZuex/P7RiXOzddEKiPYlybJEwBx31kBOgh3o1gTfm1zK0QavNsELHhc0Lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796470660;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=63zdS8ZWaGLW9Vn6WGLFBxlqZS/QEY+ewqhNEFrTaTs=;
	b=Yd6cPmQ2sRlZHLtMv/A9v0Es4okSlONMjiDw45fCHIvE9GVkpaR04ikDmbWOu7KTv9q4
	 EFF0fMhNTmeVvvNzz8om4f9pTCudYed633TVrnIe3xI3l9udERHa0kGTUtXwGDGTG+Uzm
	 /wrFQ6pKwRlvplmeZxr9ERLfNhDf7TVsJNCC1Et5XFt263g9m2DAhfL0mSviIo/Ekbclk
	 WxkDxcZRa2fI8BirmkkT/uSLokBX5rdTdsjk/R0t1iUiU86l0jyrt0nDXHwvHJCAPLpNO
	 qq7a8P5KtrvBjuRMU1q7YkC+ZhPYRU7o//RV4qhkeUrwRhSSoka6oAlQsLjqaUzJaoQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JQVPt/pl";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796470660;
	bh=63zdS8ZWaGLW9Vn6WGLFBxlqZS/QEY+ewqhNEFrTaTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tcPIk3GA3eJGSTK9keKtlyFp+JH9UGn1qzkA6Oz8sn0sA4aJsJUWS/c+i0vjX1RTG
	 XsZUTzR6zA5UmP1j6TzAM2qIo/FZgHlWz2Kw5lq+SkFWgYHA4pleXtCsezsbXcUpi5
	 fkvp0R75wpbV9vyhD0ZWQtZjtgU3NrxCO2a2B5ux+Ho5BW+17Bv8Alicyqd1gs6C20
	 PTLz/ZaUOgJOHEJ4IKJ9SwqRgNswTzceQ58IX8irLSJIK1zeinznH9lLcJuNuPBIoh
	 xBDSuyPJ4gvSfOm4RNCDeBpYf1I9duIW2+iQOVfliAHW/+C9vinGNDBXtSwPmrUxxa
	 scpVfwSUOgfUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F50B60658;
	Sat,  5 Dec 2026 11:37:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 581A4E0
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 465B160658
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T56XCUVYr12a for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 11:37:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 862DE6063E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JQVPt/pl
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com
 [IPv6:2607:f8b0:4864:20::1330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 862DE6063E
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:37 +0000 (UTC)
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3866a784546so2498586eec.0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796470657; x=1797075457; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=63zdS8ZWaGLW9Vn6WGLFBxlqZS/QEY+ewqhNEFrTaTs=;
 b=JQVPt/pluvxHPE0fReN9tewZw3/TVkUVU45/1qsIHOf2Kol3bpeR3WTWQgvb1nT2SX
 XsWnkf9B8PcdM0RLglS79PBxEOBSSrdrgX8UpKXhwUeRAQ15JOzr13c8ObcfGH2ZYGQ1
 pLAUDI3HYjS76iUoXuhEAwstyFpEuo+DKuUJuS+R50JwcMilX06+d887N0k7LfnR5dXB
 O8zkVSbHrNnusIDpRL+ZThzRsx0DfzC/9QPBN+8bV19kpj0dl4QErQnnv+NbQ2xwaDOi
 xb8srEtiiCZg0R7lBDkEbxX+V67tDXo2vuZmcfkuJPSGoHXyLDllgCfq9RePjAmin3f3
 ERuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470657; x=1797075457;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=63zdS8ZWaGLW9Vn6WGLFBxlqZS/QEY+ewqhNEFrTaTs=;
 b=LNLmi4HKbGV1+OUoVhpV/S1OShGoGUboFX/2OPuoj+pV0Ga8M8dCALMVn8Q0Kz794P
 64+wjW8JY5eMO+v/vRYP/0PQ0UfAxKPyh5RswKalVySksHMV+3ihMrC0Dx2yI3eTczs2
 pvRo9AhpUItYLY/Bu6N2cJpfsM8tPBR+dZ+4N85AdS6iubSFJ+FaBs/wW1cv6WjOhNxB
 vA8Pc65q6OKedVSptu0+6Ioc+i6XFJCTUIhdkOiNJz5RhDGQ5GZl5siDoEFMZgtO4xjB
 Ax4OU9l75m5LPhlqSeKHPBYTBZngg79IUgcoecDkeJi722G7MrTP/Re1lmXRDfGZXXeY
 NNUQ==
X-Gm-Message-State: AB4q+uGvLPpkEuu0SoUXd8wLQBnMD/mlC3HJkaSskYOQP6RPyOY4Sv68
 qf7iV/TK9ruLK0wilr5So8PYMttZ8ridIiTdAMZncWQAyYOkt/WYUR6Lyvf2DkSl
X-Gm-Gg: AZFdTZfMFkGH8rkhgqOIToHYjUngUEAnsbLVkVohyrEu0HY/xDK2j9f9UXak4zS07Hd
 ZZJC7qdv7TfpI1LlKs5mFS0vVTaxp6AeOKHmq7bNA9DuaQYCch2ogyKxGj1s0em8zQjXwcW9mb3
 QQkHuSK9ggtiRO/7+zYVvei/fBZhTX7VJ7lFlGnWjEBgelhFX7bja5R9J8zrdI0uJW3F+DIflK+
 rSGrpoZHIlUCHbd081+cGzUjszndMyIWhWrtlcP4b6mBc+viMfyk3B0exJkSLaqFbcZ9eiUkNbs
 tujrECpUVuyW0P+6lm5d6zlBavKrEJpN/WnHytC8sKeTuXOPnaFksZnz08vvBBGB9CGLr2UT/Le
 cKwYZkzFWzPwidzPiOl6FBPhQsNbrAKZCODYaUraXjF/Rr74GJ3eth7Kp3XfUvtA5KHrV+TTxOp
 l4+jg1FtEdcR8i1nAVk0MSDQk86EEHW3tYfUHcd/Jgzxj3kwHhaDZYJnJ3TSceQHVyQaocnPyRp
 yFCO7/2YnjPShdYwATcY7Rj4nVyeBlTb5jlOrwIBp5oUOr93ZdkACE38UBR3lQZcFtwJQ0Gklk4
 PZdgod9cmOalZ4C67OEhRmshrhjFWxYjzfuRlxgl2XRFSJ1xHLVUKqI60Jn058mRQhMaI5RfI38
 =
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id
 5a478bee46e88-38752129223mr4615971eec.25.1796470657021; 
 Sat, 05 Dec 2026 03:37:37 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm18567758eec.26.2026.12.05.03.37.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:37:36 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net 1/2] igc: restore hw_addr on resume after a failed
 register read
Date: Sat,  5 Dec 2026 19:37:09 +0800
Message-ID: <20261205113710.1833153-2-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205113710.1833153-1-fxgsell@gmail.com>
References: <20261205113710.1833153-1-fxgsell@gmail.com>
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

Restore hw_addr once the device is known to be present, as ixgbe_resume()
already does. If the device is really gone, the next register read
detaches it again.

Seen on an I225-V (rev 03) behind an AMD 600 series chipset switch, which
loses MMIO access roughly once a week without any AER report.

Written with the help of an AI coding assistant (Claude Opus 5.5),
which found the bug and drafted the patch and this message; reproduced
and tested on the hardware by me.

Fixes: 9513d2a5dc7f ("igc: Add legacy power management support")
Signed-off-by: François-Xavier Gsell <fxgsell@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..3dd2ee9a9011 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -7549,6 +7549,10 @@ static int __igc_resume(struct device *dev, bool rpm)
 
 	if (!pci_device_is_present(pdev))
 		return -ENODEV;
+
+	/* A failed register read may have cleared hw_addr. */
+	hw->hw_addr = adapter->io_addr;
+
 	err = pci_enable_device_mem(pdev);
 	if (err) {
 		netdev_err(netdev, "Cannot enable PCI device from suspend\n");
-- 
2.56.1

