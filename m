Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F348606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JF6jGe8e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkD9niRi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4831940555;
	Mon, 21 Dec 2026 14:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ALmzEXTduIjD; Mon, 21 Dec 2026 14:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CF5B40563
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861775;
	b=ErgFe+PJC3hILPC5ugAoVL71pgL3TsbMVhICZthcqMUck+07oPxAUhVl8hCGUXQI7/hp
	 cL01vJSB4S6z9sicAFHrVBItW1E5wIwTalPWknjsD3EJQNHaUBYuQOvUsqiOSYYES5Pff
	 fCNJ74d/NbAUSmy+f0c9mz69l7aFNTACnAcVWUYStIeIlFN9K3YUXIc8FXJGDhQg5gdVc
	 bzQ3UxcJhVHuVQe+SgKuT5U8Ar5UNJKFzbji/HjLNk92T9c+W712GQfgxTB10MieUlLcU
	 XexMAY3IU3G/TNAU444oMXnoftzA+J9SRvAwuZjP9wxz/29DiqbhIIeyBdpF5SKdv9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861775;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Hc+nV8khEK39ZmDEE61yYdFSsBHJMsxQe3PNKqzCQ68=;
	b=hJGGOHvei5nlZyWWgv4NzYzsOEmPlitTDO4Xd/WOeBcYex1/0+MNlL0Pbqu8S0xCMVnN
	 vF87FYGFpmLnbcQzWV0m1YPiG2qXtzrverpYi3cl2SUPV117a15roWM/4Y6/cTt6xGDG5
	 rkQxlfnv1Y+wZmKzoI+HERBA/UtVDT/OA/WUxJK0E9EesEheGyGHWSE3u/XPdS+x96yQv
	 qiiOGMR3ARt0x1NISrUBIjt9XbB0Y/k3NibuuhvnZIpTnbTAhy5JX3kZHhDzFFtITexVh
	 ygpyRsHlFF4zEZcReEj42p/zLqfwXlvQ/2UdlFGg4t8URrl/sNJOblYLtBDz0afIDKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861775;
	bh=Hc+nV8khEK39ZmDEE61yYdFSsBHJMsxQe3PNKqzCQ68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JF6jGe8eCJ0PJc79SChpv2NxXKEduBiKgqz65YiHDTlsG+ZGvcahkieCAXN/z0zfq
	 USRyGvqiaOrB63oHFLPWY/Jn8ogYyAEx+jHI8UocTDH7HfB/KxSXs0sqAO8oEI3uFg
	 ruB9VSSuqVlR3nDNprzqXc+b3UON/UGCGy9wr+8QhE1UiFRmn45zNQZ6wvQKBR+hSZ
	 jAb9wdy4eBMggiGsrTG8lfU47MP7kujgGwZYZ0Du/PsovYWAIpj+LOkttu50NoKRn5
	 qIUTTGHAynGVqKGv3XaOli3GCtIRvpiCoTWqY22/mDnzeLdFsuENr6nHvAhoSkOrZr
	 tWB/JBVcCKkuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6CF5B40563;
	Mon, 21 Dec 2026 14:02:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62BC8105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 49224605FD
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9KXsqHo7Fr84 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 03:08:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6414160613
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1135; helo=mail-yw1-x1135.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VkD9niRi
Received: from mail-yw1-x1135.google.com (mail-yw1-x1135.google.com
 [IPv6:2607:f8b0:4864:20::1135])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6414160613
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:40 +0000 (UTC)
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b8fbef93d8so4094487b3.3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822520; x=1798427320; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hc+nV8khEK39ZmDEE61yYdFSsBHJMsxQe3PNKqzCQ68=;
 b=VkD9niRiI/c9TCPEwIGsFW8r/pyjTqNzyTYi9m5S8ua2wlkujKmx6ABgbFMmRFrPQu
 zuXT3Go5HUTthWnULydmp9/xchrF3X4OhNNRe/xjOTj/hrDzRj5rfVUDEM5P9iLHC/l4
 lVJEKiO1YA3Qjcr2/V67AMf4+dIbbcOuffgGdX8grsrg5wfBuBSZKRRCSgwGwSVnUkEO
 GPCEpVSd6UUlGzzWVaZoc7jjNLo36oHIUCjCrF5r+fohmTIu73yTzRhibPUwRF53YYiX
 Cvq1U6AncP0xtOysaMgGTKYA8AWo/j7JulkJg/qiQlajL0a1Tb+47vFo8JCKEYX0xgLw
 zmAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822520; x=1798427320;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Hc+nV8khEK39ZmDEE61yYdFSsBHJMsxQe3PNKqzCQ68=;
 b=Q1WCSngHkk89+2Ibi+DkdEENbQs8LGYGRle/hXE7xnVuvSxjGh9Y2xmoj7Uo4wQKZ0
 Is2McXtvapE+g4rlqTIKPUTHRmcvV7QsrMOSibxqrLnsDC4dpVKEYz0a/iGV/IayY8xO
 LCrTb0er3Lu0jwhyclOF+gBozI7Uc5QY3E+inBJpwNFIHVmBGD+7sG9s1hH8dQ+VQ10R
 kPpi9BEmWsEdF/gFWEPRc1lkZNWocpGzSjrEDpoGm3Ci3/uEspERQ26XsawhsT/9xcjK
 WudPYivGkl/u9wB5UD7Jy3HMbLZHxXdxRUatUpdCDJnsnB9Tt5FCZ2I0xHlUvcMHcnR3
 +RnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFKUBKKNuaKSl9uwXj4vFZ2lvXVa7g2JTUf6YeNyNXG/5Tg6cXNG56Fq6op/1Wuj+RtRKtMla6hgJ5H42e8ka0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uH/JWgCbmqc/DCIN3jOmIthckdGc5BdL7AZfVpJ6q8fHh44GqOs
 KzhYGASCTcBbkDVP0Ui4nXjPC4ZqKoY9oj2u0+f+XZ/3owNAchS3ZzoM
X-Gm-Gg: AZFdTZdKx7f2c+RmPvlunwY16CHiSuk5nJaXHQeJb1u2OnOBUuIW1l9AOQEu1v8s8uI
 2oJ5Wlfqka0+2a5s5oEKIYtoEaqpzDrS0Y1A+gq4zv53uYS6hbyrjTDGjpYfnemgwWvNkfxbTPw
 lkVSx0YNRW/mroda3sCGwQ6Rva4ooF/s27U/1XaNew7RjPp1+FlC/uH7Vop8rlRQLmumgqgalVh
 5rb196UzQIDjVhw3XVw+Cb5eXaNN0552HX8acagEsiWIMRBXszmyeFa8mCturWQNg/rAaCEk/vj
 n1M3NAl2fsMM9DjqP6OnN8yeOiYtHApNDEbMM9/lDOBXfsQsZrf/mMeaY7Bie/tnR2d0uBTkZS4
 BMz2G41pCStl87Ul0oP1f+Bi0BaokMqCCImOwcZ33PpLd835wzzvzPVVrb4RHp4gAkhJ15Qwy8N
 siuBKObroKf/Nt7vQaK9evFxMyNxeEKl1esjcrPeDgAAUzPcdG3GAOqUdm160h8Fr3cbp8Ss7FJ
 /JyOPPakXn0af8PRR5v9PWnS0OESSdEYwm7uNG0rE4idcXVHbu68x3xkWcEmFnLLDhdDtgEqwfv
 1ZdBGsIQxNe6uva53yHz7ZF/MNgav/BoEeeHvMk3EwpMEql/kvtC43y/IOpT/fDCkGBPIIEjsSv
 Yg+hUhQ==
X-Received: by 2002:a05:690c:a618:b0:8b3:500a:99e4 with SMTP id
 00721157ae682-8b8e4d9a2afmr13788867b3.16.1797822519899; 
 Sun, 20 Dec 2026 19:08:39 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:08:39 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 2/5] i40e: clear ring channel pointers when macvlan
 setup fails
Date: Mon, 21 Dec 2026 03:08:32 +0000
Message-ID: <20261221030835.2626358-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:02:50 +0000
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

When the first macvlan with L2 forwarding offload is added,
i40e_setup_macvlans() sets up a pool of channels and stores each one in
the ->ch pointer of its Tx and Rx rings. If a later channel cannot be
set up, i40e_free_macvlan_channels() frees every channel created so far
but resets the ring pointers only for channels with a macvlan bound.
None is bound yet, as i40e_fwd_add() binds one only after the setup
succeeded, so all those rings keep a pointer to a freed channel.

The next time one of these Tx rings is configured, for instance when the
interface is brought up again, i40e_configure_tx_ring() reads the queue
set handle, the channel type and, for a VMDQ2 channel, the VSI number
from freed memory.

Reset the ring pointers of every channel before it is freed.

Tested on net with a KUnit run of i40e_setup_macvlans() in a QEMU guest
with KASAN, the firmware replaced by a stub that fails the second
channel: without this patch the rings of the first channel still point
at it after it is freed, and KASAN reports a read through them by the
test; with it they are cleared. The kernel's own read in
i40e_configure_tx_ring() was not observed. Not tested on hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 1d8d80b4e4ff ("i40e: Add macvlan support on i40e")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
The failed setup also leaves the main VSI stopped, because
i40e_fwd_add() returns before i40e_unquiesce_vsi(); this patch does not
change that.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 4c092c6f4..809ba504b 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -7799,8 +7799,8 @@ static void i40e_free_macvlan_channels(struct i40e_vsi *vsi)
 	list_for_each_entry_safe(ch, ch_tmp, &vsi->macvlan_list, list) {
 		struct i40e_vsi *parent_vsi;
 
+		i40e_reset_ch_rings(vsi, ch);
 		if (i40e_is_channel_macvlan(ch)) {
-			i40e_reset_ch_rings(vsi, ch);
 			clear_bit(ch->fwd->bit_no, vsi->fwd_bitmask);
 			netdev_unbind_sb_channel(vsi->netdev, ch->fwd->netdev);
 			netdev_set_sb_channel(ch->fwd->netdev, 0);
-- 
2.43.0

