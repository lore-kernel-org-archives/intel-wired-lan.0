Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ECC606A322
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 11:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1sU0d1VN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3cgLZvW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B1A34058B;
	Sat,  5 Dec 2026 11:37:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S0G_zwCx4FHi; Sat,  5 Dec 2026 11:37:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C08440592
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796470662;
	b=UNyZ8Kwcp3IZwxC1Ca2IQjL3Vwo+lLq+9LRFBWaqk5J5E0gq7u4GQqU5UYAHU7dvUpum
	 hc6NYPtdyHGdZeGUDhVzFwSxcDr6itQV0XlrJZeFGLNV78ZHFxOM1gMpRlIghtcA8+/Ex
	 N/o1h5ujmJV5WvSxB1fEPNJBgtNExbxrru4W/yuQxG74dT7g40jEAm4nNjo22fPmk+DI5
	 +gSow0j/7Za2jwH5PYDdMjvUwC8DaKLCPdLAK1s/0RboC6ijpMGzlue9OgqBlviGpJmOp
	 4AEUb9MuiK44HszgkOsuYT00UkvN7xJLuPPBTsyMkwTh8bwmn2ASyZhKLxf8T67pXnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796470662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kBZJttqsclP6LZt29rgskSbhCXfeKbxoDwF+xH3RtD4=;
	b=Vt6LP4bkXQyCVp2JqUB/YuUzSWpfHSW/i2JH8j/+iRuYvuiAiSYB0erv8UVMmQzVjDW5
	 rxkPWrVv9qnmCaKn5Nh9fh+FKMtBXAWEnUuidgJmps4GLjAJaYtkzSrwZ0iHDD65rIZlZ
	 apn5mMPGgyQHJYrEZcZ7FOQCI3i/5vHyjzVnVEsAmvH2bAbgmd24Jf+XAYvHndbZcGgfv
	 EQ1MLkm6W9WV5tSCbvXSZ9P7HM0GQDYHj4RngeYfDhLaCLN+Lc3vfZt4GYU3cXFpHv/BD
	 t+9u5jT4qCZx98y7C+dyDkFDzF956v9FOmEDMb7PK18ZvxcRsh6jZy1DQWHyhL1ZOWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796470662;
	bh=kBZJttqsclP6LZt29rgskSbhCXfeKbxoDwF+xH3RtD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1sU0d1VNEr7nFDUBbu/iBSWq/oRqTKNw/rtGeL7o3Vj4ZoA2m7iLMKfgLtAARclrI
	 7SH+4dAM1R+HuedY8gjAhCZ6G0etRafRui6mpq/7Z8t8wQspQLsTsVf/TovhHtbyTk
	 kF4ogJyelT8IHdeTFApa+HoOO1kcKuQtZiHVW9jQDpjb2nfOH4senNB26jurZkYQpm
	 TEQv2mUmR5/rJTKVrfWL/uPo4VPrGCnFT57Ej7KpHkVZnqlxAX5Hvq2DxCtKmI60XL
	 dk4bOMnowjEmlHk219jyvBQcGj4q9nJRtAKsFoIHpopwMn/EU3ilL4ek1nQTaueldA
	 AiBZrkU/y+Dgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C08440592;
	Sat,  5 Dec 2026 11:37:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D4CAD36A
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BAC4C81E56
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UneptawPxdZE for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 11:37:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2619681E55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=m3cgLZvW
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com
 [IPv6:2607:f8b0:4864:20::1333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2619681E55
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:40 +0000 (UTC)
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-3874cf36e63so2562228eec.0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 03:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796470660; x=1797075460; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kBZJttqsclP6LZt29rgskSbhCXfeKbxoDwF+xH3RtD4=;
 b=m3cgLZvWlKQlPOjhf2Y79aJQQRTshvKEGQ/Y5z5iFyqkKDtdzdt/Df869BZ9S48H3i
 fPnc8HshlFM4XM/aXobsfinEFOAAbznJgUdkescWRbGboN6yUPe0Httm558d1gcvzDvs
 D0H2JiRerHs/0SOuycyFJ5V3wso8qnadjFtSUaQR3CVcJCZmfnwNKgcd7IH3FH+jw92V
 qQh8bFyiWp696mtfrL3eqrVVTsJyQIxvKDojmGcxAxFW2HjW26/VYZU3JJx7ilSc0lG8
 w3dV6D2zrwppFJADbztk31aPW8c3aWlGM97nSk8UogKiVoVGbFY9UB6R2DDMauOp4QPF
 b3KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470660; x=1797075460;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kBZJttqsclP6LZt29rgskSbhCXfeKbxoDwF+xH3RtD4=;
 b=IYXRnzOXrpKJE5kMckYvhy+i0RmDhHsthy31SLaQFm4uom0JxYXYAVNHoB4tNZGK5d
 o47iYoiwyNE36M8ivBOHddEXKBAjfQ5H70J9WKKF5tAAQwLOtFVBmfFs2JueAFGEJrpk
 TJpA8V2QEp2JuIelLIdAmQtqkp+2KQosI4ruXjwdIXSxml6s0neWZVsxZVyCPBAFn48B
 h2ICM/gLm7aVmVcYQ8TjPEYRi7jggorZVcrPHJ3ghSdRWMXoRjQZImwhFaFQZkehBLnU
 dowlsHOn2HISz9gySFUJRPbrIIT6LXBCGJex7Oz1grEwmbbjxyrZHTa+LUtL3h/Mii+V
 3zWQ==
X-Gm-Message-State: AB4q+uH6pWzwQeg4MIb09aBmQ4E+2AIfph/wOUoXovkW6hWyOYookSti
 4FUZBXczpPZo8PMuQWL1r92Wu/y3U50PhK4mKyR8n0Sw7xGWL+JSDNFyoTAZ9l3g
X-Gm-Gg: AZFdTZcx10ctwbwS8H9vQ4I6Ts+CCgbFK7+hsNY1R40coo4ZHofQK04OUZjAWMrOryA
 Jot8v3t8er3AOiH0Qf1vNvKrZfMmMnytmDBNeR0nsuXTs29P26vjlDfm3xMF7kvAJOGrklHDE6h
 xgTinUz93k9Y4iIsiJ8rrhy84xkTQHr9nScgPjttCEBwoy1p5amOJt1+o6cFeuOC+iDC1pqsKbc
 2ma57ZxUXbKNmPCQH6grEQwMJQN3t6ypHcepmsJBhQSSnFL1izxfDQsIl9zUDI+Yr1EcqA3aIdZ
 Qby5+qYkX9QydzPHIcRhzJ/4aYBV89t0IHE9IQnt+HxflK/XhNGYEgRKK/0g2yh1nT3j4HsaEnA
 SVvdUo2sP3GVJoySd8FlvD1+pe3N5Jq2uJDttq5rHeP0hw0mC/VyNys0IV5xBE1W6q9D0PXx+94
 ojZm+RFlfujqcUL9UrSpuuzIjRYQGjIK9r9iDuHuoZzwhk6YAyD/lymLYuk0qcEAy+tibjYsNBu
 a1nBXhjtzG8YuLSDPisS0+4pakCG3DkSGt7WKZ5sUMTJoatelQdnuKRJxJdhA9RiQQSu3ttgeFh
 rMuwX9/M/aPrjR3j5HZiWd5TT0OVYCeglSaqvZymYSLOUXPhnTO2mBLKR4CUJqElQshDEGtJ+oA
 =
X-Received: by 2002:a05:7301:b05:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-387520f0939mr4900412eec.9.1796470659764; 
 Sat, 05 Dec 2026 03:37:39 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm18567758eec.26.2026.12.05.03.37.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:37:39 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net 2/2] igb: restore hw_addr on resume after a failed
 register read
Date: Sat,  5 Dec 2026 19:37:10 +0800
Message-ID: <20261205113710.1833153-3-fxgsell@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb_rd32() sets hw->hw_addr to NULL when a register read returns
all-ones, after which every register access is a no-op. __igb_resume()
restores PCI state and re-attaches the netdev but never restores
hw_addr, so an adapter that saw a single failed read stays unusable
across suspend/resume while appearing attached. Only
igb_io_slot_reset() restores it today.

Restore hw_addr once the device is known to be present, as
ixgbe_resume() does. igc has the same problem and gets the same fix.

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
 drivers/net/ethernet/intel/igb/igb_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..3667a86df248 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -9607,6 +9607,10 @@ static int __igb_resume(struct device *dev, bool rpm)
 
 	if (!pci_device_is_present(pdev))
 		return -ENODEV;
+
+	/* A failed register read may have cleared hw_addr. */
+	hw->hw_addr = adapter->io_addr;
+
 	err = pci_enable_device_mem(pdev);
 	if (err) {
 		dev_err(&pdev->dev,
-- 
2.56.1

