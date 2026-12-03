Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6183F606A333
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 06:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=etoh9o8q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 418B1852B8;
	Thu,  3 Dec 2026 06:14:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0FILBvG5W56Z; Thu,  3 Dec 2026 06:14:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7B71085320
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796278471;
	b=Dpo006uf6iF8k1pwGutvrNqKHojv5FJrlBpF0epekGqkXBxdRs9bBn3uA1RygE8RhgZk
	 Y2TY1XBv2S6Y8WE3NBWslyWUm39KfQKh6uuHM26baa5u86Ip3WPl0EbEUYKau61YMbYrl
	 qSJhIiQ04QUw5aqFekMcS8Xa+KqRjrby0FozUcDaY9grj1xpPvT1TXziyNw9sagajmTgF
	 cMnRurQ/iBts3QZAniWRPwuxnI80XpXGRAZDtf9oZ92FLIUNjkdars/O2cIwihUdoL4D5
	 6LgqEGwq1OlQ9G98b+bbieHfEywwTatxbRK2fWmW3m/AHGbO6gfNFq9Yp+Orr/HaBJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796278471;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=x5Jwngk9fJHCUvdXJrzUDZR8ljrFiSFMEQ/qU4NWAj8=;
	b=Op3qrIiaOQoHNWJzLjoRB05+lv9FPkBgiH5xUzHRuQlva0jN4glf6znC0Ofoi+2zuCk7
	 3i30DjHwF/R08yVkGmFSqgjhj7MTqSlNwmNTmiiyhQSfaNfNxNnhPfNPHiNzYx8TxxNpe
	 nbU4LrxPbCBAN0oGDiIdUG4H3wgxS1zH8+egUQDQ1jOoes+QFQBg04Oe/OR0ky2NJRFoi
	 +nLhpJN9FQpV9I76kuoTsCC5EScQQFl6mKN9iCgBvqsmsJglvJO1XsQ9qPas/KSBG2r5J
	 eOww4Ltcquewg5dhYmSYgjC98+Iqm4THiXKQ9o10vbYrOLIAID3Ub8owmGmmLefsvgw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796278471;
	bh=x5Jwngk9fJHCUvdXJrzUDZR8ljrFiSFMEQ/qU4NWAj8=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=etoh9o8qbSkvr1MwPVDIv1MGRTw4XN6QyAe1lAPZGxrC5zOeJXgRx5O8zp9jvXkzT
	 ANvG2LfVUyDDHcVMGm0qm+r28UjRqxUWUbu5Qa7ldyKYxb5Ljgt4ZxFrcbx9J3zFpQ
	 +4vriih1PgHCcZsgGgpZeq2Q2vzRrmancbyQDgdovr4zFWU91jMRE9Z56QUSXlL6EP
	 p5CRHnKovH8wwDw+m3cZW0Lrtf334CNXpgrLH07nVJdFIbW2zloWIzMPo9qJrJuGGx
	 zeeJihMva6+z0TVwmIF+SPYMYwXvgmDsEFxmhIDrjYNHF//VzEzdH11fKqo3YxFnxj
	 8FYG2ogUlnOLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B71085320;
	Thu,  3 Dec 2026 06:14:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 67943158
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:14:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 64EBB60A72
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:14:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ys8l_jwyPdAJ for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 06:14:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CDBC607F2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.85.222.176
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.222.176;
 helo=mail-qk1-f176.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7CDBC607F2
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:14:29 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-93f2f2edb19so1155007585a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 22:14:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796278468; x=1796883268;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=x5Jwngk9fJHCUvdXJrzUDZR8ljrFiSFMEQ/qU4NWAj8=;
 b=nGJxtZj1UuydDn8z24GeKj3NZZMgXICm5083vaiB6e3TM/R6qyHkcB4pTugXqZ3jif
 F1MqVw8PU9OdgfsMNUqPXcKUrcnv0tJTZ4jQMJRR912tLeoqQWcH8YEs+L8N2B2WrkLu
 XAwN8AkXES4OiAPqVIv539onjQD4Ft5WMJ+elX8244LD388csUcp6V+hHe+YtAH4nqjH
 RS9xvs6AtVQBbatGxXyZzk4BjplMliK69P9bAU8AmQ7fMukoQgn+fpYEsoB/ElKejVvV
 +q7LCZHrVZbiHOZObGFDEifKTxnkEu+x7QR2+OvvfLWtxARhFPKu5pbU1woZ3P7Bm3Tt
 4UKA==
X-Gm-Message-State: APuU4Z8PlT3HpG1tMCavl8OqLxXhyvPb99YBm8tpOY5kBjY6Yd4eyKd3
 QiIyhLfhlYTq5lcKYwXaEucm+hK1IHitQft9OVHYSYM8mGTCewM8ZQfP
X-Gm-Gg: AZFdTZcr3KTKt7yEw2nSIv/LvaRqBx3xRNLCnreHFpW8o+RTb9uVKBYUXlONzfm2qgr
 KJfMBJA2Oua3W0Fo2aRntvP/+svZORJbaTnByaLpaMLiiRTgcLpTOqEAXK4F65WTEsRPEIyPBOa
 0sL+3thdU62UQTWY6bJMVLYWAjvGxpWMY6F3n/U1IhC/i5X+x5+P6Q2K/qtwAfqNRMygJF/5MLN
 7A24670BeDPfj5UfKxEcCySTt+MPR1DXGM/4JvMbHMI+3YedImSZ3d5QcNuj/P46ZVI4KyHOIDt
 EKMGk/yGWKNXhoC7A/o2EKGdbI7eZiQSD8lv3PI43wyvKP4xk5kQFVpy3sWqw4gcyMaRsV+ssS4
 nh4iko3bcZJO827bFRji0V2rWquKKWJZbNIhqpFzzrMloZfM2DlMZbeKPvzxzELMFsyza9jHokY
 9oNJHyXO39uTzOjoGZKLpf9m3xOiDQuy6Ndzyha7b0aZL50qJ1g5fVNl0FYo1pnxK2N5MWvjTGw
 /wPF4AM+YR3c8Qp2xAwfRkRVOPor9Dvy2/aOxEPvYriFtbigbjuBzJxo/wQfZGI2PAJSj7iJ7Wk
 ZU1U+6mBErTgKulYjf419YjPU7TDZ/GBKGAe34Rkz9tx55mTFQxjaSjZp6htIQIlI/l4+Z/CRgz
 xraceGTfCZSOKaprb3RML3hWG6t/OIHtp9f3CQwjnpl9xmWtAxIRb20PoARxBx9z46AMga8jJ5s
 Y0hgM0qsD2Gr0Vn6QaOC4/vo6J
X-Received: by 2002:a05:620a:6484:b0:939:fde0:a71b with SMTP id
 af79cd13be357-949ba6c4bf4mr7707081685a.0.1796278468084; 
 Wed, 02 Dec 2026 22:14:28 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9217efd0637sm213187116d6.42.2026.12.02.22.14.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:14:27 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 01:14:24 -0500
Subject: [PATCH iwl-net] e1000: always cancel the reset task in e1000_remove()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWM2wrCMBBEf6XsswtJwBL8FfGhptO6XlLJplUo/
 XdXfZnhMMxZSVEESodmpYJFVKZs4HcNpUuXR7D0xhRcaL0FwzvnuOAxLbBSVK6d3ngIKfZx72M
 Mgez9LBjk/TMfSV53zqh0+g86n69I9eulbfsADmTBp4QAAAA=
X-Change-ID: 20261202-e1000-remove-reset-task-f2c8d8518822
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, 
 Jacob Keller <jacob.e.keller@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

e1000_remove() skips cancel_work_sync() on the reset task while
__E1000_RESETTING is set. The check was needed when the cancel was in
e1000_down_and_stop(), which the reset task reaches through
e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
cancel_work_sync to avoid deadlock") moved the cancel after
unregister_netdev() in e1000_remove().

Every other path that sets __E1000_RESETTING runs under RTNL on the
registered netdev, so after unregister_netdev() only the reset task can
hold it. The check therefore skips the cancel while the task holds the
bit, and free_netdev() can free the adapter before the task clears it.
With __E1000_DOWN already set the task holds the bit only briefly, so
this needs the task to be preempted there.

e1000_remove() does not hold RTNL there, so cancelling the task, which
takes RTNL, cannot deadlock. e1000e also cancels its reset task
unconditionally in its remove path.

Fixes: b4a8085ceefb ("e1000: Move cancel_work_sync to avoid deadlock")
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Sashiko pointed this out while reviewing an unrelated e1000 series:
https://lore.kernel.org/r/sashiko-outbox-245054@kernel.org
I know of no field reports, and I could only hit the window with the
test hooks below.

Tested on a CE5300 board with KASAN and lockdep, using test-only hooks
that queue the reset task in e1000_remove() and hold __E1000_RESETTING
in it for a second. Without this patch KASAN reports a slab
use-after-free in e1000_reinit_locked() from the reset task, with the
netdev freed by e1000_remove(). With it, e1000_remove() waits for the
task, and unbind and rebind work with no reports.
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index a52fff0259a1..d79e7ca69792 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1270,9 +1270,7 @@ static void e1000_remove(struct pci_dev *pdev)
 
 	unregister_netdev(netdev);
 
-	/* Only kill reset task if adapter is not resetting */
-	if (!test_bit(__E1000_RESETTING, &adapter->flags))
-		cancel_work_sync(&adapter->reset_task);
+	cancel_work_sync(&adapter->reset_task);
 
 	e1000_phy_hw_reset(hw);
 

---
base-commit: 68be40d53028e490d37ff7e754dac4afae2ef421
change-id: 20261202-e1000-remove-reset-task-f2c8d8518822

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

