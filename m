Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387A7606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 07:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CIyVGZbu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHq91/J8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1736860A86;
	Wed, 23 Dec 2026 07:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z6lrKZcQwqzm; Wed, 23 Dec 2026 07:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5CFB7608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012493;
	b=LUAXpSFW3QnUSU3/zmWXcQva9KtJsuqPKmUIjKU46cU6if9ZFSftteVCT9sZcCcv7ss/
	 w37hWBbFIL2LE9xLWW2Lh61HciPOzPTN01RxhSgtxGHj8ynnJ/U922DIO1z/tuwVaZTJO
	 lqLAbnNYGZ9653xqR9B0GqiWwBUZiJ+xeuZgwsKXC5pMyixHLvYnkpjPoO4WHsbvoMKjY
	 yhMzXrXoH23V49yp3qagXKFCfB+zAAFeGpaYj7gYB7//N/oiFb51N1G2OiyRYtmWzgsp2
	 p3vh30gnqbF8MAwFn2eR6LWPZYftmbJqTUp0J5ax4juDahjsD2/Y8QFpNk1zyqQ6kdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
	b=iLLpdajXqJc+1FCjPF21uXWxAJiDg11IWx7t/lYqbudimTtdVysvlicoP7BHoSAnnkqv
	 zh8PPqApcvtGzLJlc6U6N6N0hwMGptjsw60tVI+hEAF4Jra5vg6H6V8ESMsAxG8XHJGIR
	 oJnTEjC7lUbZp4yoq0dk+GMzPjnEqrUDwEumBJuHd2DfR4sRTfd+R0qHWGyuIwamu/wzo
	 tO3J4B/SXvKOntWJ+p52+epqlh+LrMhY8G7kyhrJt7t1VIy8fhTbY+1y5JgRe30zs25F8
	 iPKIfE/ua85QovKYtgB9En/wMK1sIISmc9mnZ9bgIzyLA07TQVgzfvA+hAsc+O8KLOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798012493;
	bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CIyVGZbuiVayCj1XGlGL4B4XYAnN4TbTS4a/hBr/Y67LcYIKEarlz9KVgc8wNMJTV
	 Af9L0Li0xuEypFKPEvW1c4x6oXqvMA5v8xM+dPggfxqpWWSyWEN/aaRD/kouMBu8Aw
	 L/XILAxGpVEE31ucWIPHZVmXu023fnjzLT0rY4Wq06464f3afXSPKHdCtyfgPE8xEw
	 ZqSQsBcU+rb7buZLAoXMviIyirpciiLmFksPSmtDV1Yu94AlAqrXvQhy3Gsi7ZDv41
	 snb6wy+q89AHpjSpTa8EyTG7HfQua2e97XPQbKsC/PTPcieJXnmHZxvrCYteYikHS/
	 WAoYjCIfW8zww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CFB7608D2;
	Wed, 23 Dec 2026 07:54:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 64F942F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:54:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4BA7840A86
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2oHNxsqWmVJZ for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 07:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 892AF40528
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xHq91/J8
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com
 [IPv6:2607:f8b0:4864:20::1334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 892AF40528
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:54:49 +0000 (UTC)
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38d0f7f4e85so265654eec.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 23:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798012489; x=1798617289; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
 b=xHq91/J8BjA/ceow0b3P2iJWqMxKZOk0MlbqsMzgbfaEVQFCBgTsEsH7JWw4GvwLXQ
 9HTl20h1VSdG/QCFqWA2tAMR9jOl52rSDOmYWeDmP2nbSMDURlwGxshvscowha9/w7Kw
 bw3PbGi8qRFYNx4XaK+kncro+d/KWJW6AfWoJNqePhykNYuSqeZkM+yrb0rPg+dW8RdV
 UjAFGH1zt9E+zY3tnS9Cr/rabZ4bLjKQLR4NOtpRLGMBLeYtuhihr6s40pMvOOunqn6o
 NivYeSeQtQ6M7gDQd0a8gXcUHks9YnT9AvaBt9ijtKsDkf3Cedenm4yu848Ce2m79hcv
 Uavg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798012489; x=1798617289;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
 b=PulSgLFlGORiwhFjhYw9yGrxIT53ZDcgJ0T0oWROs7EZIy6PMdlBhkoW/YBBwqIqXV
 5PiAnujCsqBEw452FCKOvSy7B8PoI/G+EHP3glWo4HQSNxLCbxipcIGvwyU/S2z2Buqf
 TQMmucjVuLHX0BLdCgu7gcH6ztgV/q/KqpUYeioHWrWwGTn4FmTEXEsSBUiLbNdgdLoY
 wn0VGsusDtArlJWo7fTc8nbdLykK3uAzFwXbdY/z1RuDlIy5WRxdpKrxpAB2BQu67iwk
 e2oGtdRO5azHBm5gSXcDBJmpRSSBOE+ZFR0vRmFFN4AO5QllVmiBKfY48zIkGrwplv/T
 4gIg==
X-Forwarded-Encrypted: i=1;
 AL+hErEwEt76ncD+0rDFHwQFH6XSr/3XOUU+jvgXxPh/Dn7FlO1+9OQ/9ktj546w66UWPcXjH6In7bjIkGgm/PSR9fw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFAsx1l0N5xOTBpfo7gmdnysQXXAoXVXiQMAnh/SD7mpUrhym1m
 OREYmLasBt1YgRoxtt7lsupJ+BSNXQweflJBYeW/QtRFSRMYLWY6bt1w
X-Gm-Gg: AZFdTZcOCc17RW80KscgOC95W/eLsv3GDZSN/NRupuczNqUf1XKyh2H0qT3x6bccQBD
 iovOHIfpkbClYh1xLaQEYmUJfHJO2rKuGFj5GzXZuvwMOXQv/76+V2Zm/nQr1krM6F3VpLccNTn
 0JwcmvKvuellf4vL4+2LEqP9Jt6pyXLkTCxsqfo5A/Xh8wiuZBWWkbcPb0yxgQwrah6+bfTp/Ur
 2sz8yMKFwoRqAHtGk3J7UhH6f2XyAc0hpQjnWNcaXVCRnYWgFR/Cd1FdUHSCXn5cWBveguGXrfY
 VJXH8CGItSrpIG6p+vKQfyZ9qbdiQGZAkiXD1vev7KMwGcHeIDrGhWmkrgvevfQgt2uo66B9eJR
 QnrTNtAcEMsVNfPP8/oTXFrfjakGiPuHWwDQ/nzKOZpouZbsjP8uY8vgQA2nhVI590i4vt84vcS
 NeYGmptrbvUVhc69bSOBXUbRatfhtz0DJC+uYuOTNgWkYhocfyuBiAPC0mcuRS1KJ3aM17rHzj6
 MuIv5fKuQ/lcay2B+IOlGFemLm/ZqT1ip+P1UPutb6xHTB3gf1aSBp+OcanFYYEIPKpQJa9qsZQ
 zCFkQ9sgz/A5vlMbOsA/yYuVhJB9ZTdmjMioJX2noFliFfM1lX7eFIM44+D1qg==
X-Received: by 2002:a05:693c:88d1:10b0:38a:33af:4895 with SMTP id
 5a478bee46e88-38ad4b0099dmr5690079eec.13.1798012489110; 
 Tue, 22 Dec 2026 23:54:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm13485934eec.3.2026.12.22.23.54.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:54:48 -0800 (PST)
Subject: [PATCH iwl-net] fm10k: Remove the debugfs directory when probe fails
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Duyck <alexander.h.duyck@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:54:42 +0000
Message-ID: <179801248220.3137227.1308781710084095384@gmail.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

fm10k_probe() creates the per-interface debugfs directory with
fm10k_dbg_intfc_init() before fm10k_init_queueing_scheme(). If a later
step fails (fm10k_init_queueing_scheme(), fm10k_mbx_request_irq(),
fm10k_hw_ready() or register_netdev()), the error labels never call
fm10k_dbg_intfc_exit(). Only fm10k_remove() does, and it does not run after
a failed probe.

The directory named after the PCI device stays in debugfs, and the pointer
to it is lost when free_netdev() frees the private area. A later probe of
the same device can then fail to create its directory.

Call fm10k_dbg_intfc_exit() in err_sw_init, which every failing step after
the debugfs creation reaches. When fm10k_sw_init() fails, dbg_intfc is
still NULL and the call does nothing. The order matches fm10k_remove().

Fixes: 7461fd913afe ("fm10k: Add support for debugfs")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    fm10k_probe() drivers/net/ethernet/intel/fm10k/fm10k_pci.c:2156
      fm10k_dbg_intfc_init(); :2173 fm10k_hw_ready() or :2177 register_netdev()
      fails -> err_register -> . -> free_netdev(), no fm10k_dbg_intfc_exit().
      Trigger: any of those failures at probe, which is rare. The effect is a
      stale debugfs directory only.
    
    Similar fixes:
      500d0df5b4b2 ice: Fix debugfs with devlink reload  (debugfs entries of a device were not removed on a teardown path)
      fm10k_remove() in the same file calls fm10k_dbg_intfc_exit() after fm10k_clear_queueing_scheme().
    
    Not done: no reproducer was written; the fix was not run on hardware.
    
    Threat model: regular bug. A leak on an error path of probe/init; it needs a
    failed probe or a broken firmware/device tree, with no memory corruption.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/intel/fm10k/fm10k_pci.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/fm10k/fm10k_pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
index afe939f8f4ef..79975b65b4f6 100644
--- a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
+++ b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
@@ -2216,6 +2216,7 @@ static int fm10k_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 err_mbx_interrupt:
 	fm10k_clear_queueing_scheme(interface);
 err_sw_init:
+	fm10k_dbg_intfc_exit(interface);
 	if (interface->sw_addr)
 		iounmap(interface->sw_addr);
 	iounmap(interface->uc_addr);
-- 
2.43.0

