Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F026091258
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 17:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=y1LESlrf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09E5280D81;
	Mon, 21 Dec 2026 17:28:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qiju1bDgJIdM; Mon, 21 Dec 2026 17:28:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3AC8480BC0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797874088;
	b=g2McjIpvaOAHTwhA4qEG5ovHCPZlnKX4uTe8WhmHNzKHBGL9kkD551zqYtLB1XwkcNzX
	 PU3zjSUJHgs0DmbdivCkLmjG+zpgSbBFHGdfWfTJ2ON1iq9tnwYqcnzHoNnqt/2SbEHkU
	 Pjf4D61yj3+Us2ucxIOeGHhPDvvSy1uI07JxwxaqbjfAFenP5fZgTb7xgjcfIfk0GDAh8
	 5ps3QQIGavw7sARUlNMZY6NBxGDudjVkAeJIWc9AS3jqdL97Rn4CUE9lQl22rKSR8lPwx
	 U2BFKW9UbxY4SKTow3rdH3Kyhk03AAXoppqM5Q9tCS23flQmx1yORzZTpgyY/so+g5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797874088;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bteeTqu4lIxOMIcAfLWvuo4Zdp1rz6Wd3YJTCOYHvfQ=;
	b=pIX/980evA1EMFUB22E5w+9s5ioHzdiJdzXIg6axFJscU+n1expXeCDPNFvtV0k7nQcQ
	 P7Y9ijpro7O1dFGVYd/lsAPP6n10dEMS36e3j5z5fa1T4/cf+kNgU5VLX8OyIQg78G0D5
	 XAIRaVW4i63Yl2LziX6Gr0Pv9RRgTorDRDuLB8rMv2frFQN0ZrMeUYhgT7Meno/z6Gj7z
	 whulTKOmPHbcC0Gr162zY5s9isKu/vys7GTrekgfFegdhbyV2ayucadwau71agqqHPigN
	 3RNKqDmOUbgUTM2swbzImj4WOBXNJ9nqJhJvIo9qGAMY22eH7P+RdCWtQbrGeyBK5rQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797874088;
	bh=bteeTqu4lIxOMIcAfLWvuo4Zdp1rz6Wd3YJTCOYHvfQ=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=y1LESlrfKvbKmxJDyqFyG/CHEToc44H0kW3ASqEgoAiigJp9/ccWzPpPYWx44hxpB
	 k7UUge/mfMipauavclc1311VwmfDKdADe2dumTkxd66pVXdobrp3jR/zhB3yBBiQHF
	 z4H5f2IbhhQvi4z00S7TCeC6JbM8imwY8JqVFTc/monaz9xGwCSqpFRUy1M5//SkDA
	 rTMpDpgmR+rZFNLSnzpcBpkYQPt18rc7vNA3U9RJ282SVjgyV7QSuHOwVcJC/SbLI6
	 /oZZMhlx85vVYykqLXs/ZfdYzQ4ogrh/uEeqZ9KLfiOqaeg4BLbRqCpI2LgKH0GeFl
	 Wx1YWBmAP4RXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AC8480BC0;
	Mon, 21 Dec 2026 17:28:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DE6B42F5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 17:28:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C4CE440563
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 17:28:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IZkuMqQesC4J for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 17:28:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84CB2403B5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.181
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.181;
 helo=mail-yw1-f181.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 84CB2403B5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 17:28:05 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b8fc7740fcso12577957b3.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:28:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874084; x=1798478884;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bteeTqu4lIxOMIcAfLWvuo4Zdp1rz6Wd3YJTCOYHvfQ=;
 b=fgKGgAjrI3K8NcJUxpgRckKCugnfIx5hbG+haIaurCDnNQkDF0Z4JhiaHKjqLMBQa5
 BzqKMOU6L7CDE4QhN6ryX8f2g39KQRbFsVtJDviAbWzCywTI89EnqtZQO2HbfAS3x7de
 vqBpbSC520XVM2n9tr5F0njstwwWoOn1OqBa0PzabPK5rsOeqJGuAm7KwNb9UouhfLCB
 77AuXyZu0aqGQZgs5ge3aNWJTwjcinmmyX/Uviz03UtX22R2MX8CMRhNmMhWg5r9HDoC
 +/fPoeU34kGdKtQRybOIQWCF7Wth0203LOedhvYr2Pn04WBS/Py77MAZlq/bikcJsuiW
 0mfA==
X-Gm-Message-State: AB4q+uFrGGZ40ztX6re5lc8BkUZqG5yjkacoXYNyYoCB849lO1NlFq9Y
 3Jo/Kp/KW9v5BBcIF3i3UuPgQb+i9WCwRJ7edEDLKBJXOngJO9Vt+AVf
X-Gm-Gg: AZFdTZe5vnNDbP6XhTm1gu3d88ZNtxcocYnALeMY3u4g6qyS1kG524VGznsKmayH4zn
 +lwGFLwobA+QlkJAwOeS3BuPeAsLIPFUJ9SwMQZ8ECwKYJOVTUbrH3HkSi/0y5+Qhr1MWqhpzFF
 J1/WV72NNEGdqfSbUd8C8dhAQN2LXscn5PeUWPN42AD5NMpbcNc7gIgzPri1uSjZBH7e3GAkK4w
 ZDZ8PhajIn7u/CAilOJF8atquzgifHxRSkedHwZ3QwYvuCJEP7R7Qpsmnas+nngWyUSN9GcYmex
 4UF/JeQTcuFN/YwTT5ZYAJ5fwXSQ0ATam78LwUiCqaescu8TZAvpOo/3TU/27cr3CFHlMJolyTj
 W4DqijTuLNmi0dooSCFhjqHK1rGpLsTL7JEyuM+RoDoeT08LajnP7BjpzO9WIVlUSdOgIwyacge
 oIf5LWx8NUXLZwH+Xb7yq6j6GliNDvAynm/FUdDP2/U5i5sHI7C2G/mtODy0tOuQ1N1t1bvIUGf
 lhoMJ3VM3as6+egaJtelJzICb7USWzDsC1oo0Fak2LFnpN4KtDSb581touHXBkOi0JpUycnGQ9j
 jx/BQVjUSqBsavGwb9QZ1NdPPl+5t1r6+mdMEnDpCs0ZfTmvcfSC1gnorjjFBt+uP8Uz+3ZTjfT
 JKPMSx4gAusEwivDDLhfIDvA0pGlIVdilcvPQyBqhU7yKBEbdbq/kvXOdYRu3vFMvW/HOMk5hzs
 A31cWl901ZCIUJa+8uxgZ3McO1ZBrcCmitqfCdflLtP4pDtw==
X-Received: by 2002:a05:690c:6f8a:b0:8b9:c85:488b with SMTP id
 00721157ae682-8b90c854e97mr8039677b3.47.1797874083875; 
 Mon, 21 Dec 2026 09:28:03 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f67a8c76sm23873537b3.41.2026.12.21.09.28.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:28:03 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 21 Dec 2026 12:28:01 -0500
Subject: [PATCH net v2] e1000: always cancel the reset task in e1000_remove()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-e1000-remove-reset-task-v2-1-b1acf20cf888@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3WNwQ6CMBBEf8Xs2TVtBaye/A/DobaLVBRMtzYaw
 r9b0KuX2cxmZt4ITMETw2E1QqDk2Q99Nmq9Atua/kLoXfaghKpkFiQphMBA9yFRPkwRo+EOG2W
 106XUWinI7Uegxr+W5RP0FKH+Pvl5vpKN8+Ycaz3HIbwXfpJL+Ifa/kUliRJ30lW0L6rC2fIY6
 WZMt3GUoJ6m6QM2in/51gAAAA==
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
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
Changes in v2:
- Target net instead of iwl-net, and add Tony's Acked-by (Tony)
- Rebase onto net
- Link to v1: https://patch.msgid.link/20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index d7e279b739b8d..3652732ae78aa 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1262,9 +1262,7 @@ static void e1000_remove(struct pci_dev *pdev)
 
 	unregister_netdev(netdev);
 
-	/* Only kill reset task if adapter is not resetting */
-	if (!test_bit(__E1000_RESETTING, &adapter->flags))
-		cancel_work_sync(&adapter->reset_task);
+	cancel_work_sync(&adapter->reset_task);
 
 	e1000_phy_hw_reset(hw);
 

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261202-e1000-remove-reset-task-f2c8d8518822

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

