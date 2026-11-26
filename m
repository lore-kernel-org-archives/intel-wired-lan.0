Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D97606A325
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iKzXd+ZY;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XhG4orjH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62E3980D52;
	Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qhN_OUlQXdVi; Mon, 30 Nov 2026 16:22:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2F01280E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055724;
	b=EjC9PYWbjeLlvcDw6ExH8Iz7P068zhj+jrmw9U0hgpJA505ug9T8w5MTe0dod8IDLQn6
	 ESJTQeOZ/e5xtvnla12udWSSKYSCSE1AuckfxovGlBlVGtO7Z+poLqb9X8GvSjoK1IblY
	 Eei7ky7jlbiiuabfg0jM3qpUIfls//oedCsCMbjSkmFU9kuQY5XSrC9zoK8fi9B/pTAEL
	 WO8DgWxGgzZpoth46dE2ut8ctfswTOZg8bSgQre4Cv1sXYHxPG83V06WT8TmKk/X0HgXY
	 79IaxgLgzxbj/S+32HkFbsCuP9qJGHSr6Z/W0uQJTbQyc4pynaBkjFpjplP+fGnq6VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:
	 X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7QcJ6tBuLoqHPswlbVhYm5kRSsDto3rtTMzCHGSw+do=;
	b=WU8EOn4DkZryKhETro0mC03jWoIbQDmSawD41As+nGTnrYsEs9A/rcAucC7F2MgPF/rH
	 /sfgbF2QfbU4ZbFYmzXCHpGQsMbtRVLDMcaBnVU8shtWgCvv6T3xin8tQpJoq/NvHvSRI
	 +IJG61YV/x7pfceV5W8VyWnlD+IOxPMWQXH48eCa5VT2cDjPuNq0wDKdZBfgeOUilL9TI
	 dk1QDF8VvEJjO1uNpsUdseTYjTvSKTha3TF+jvZ16sQJHTz4uUo1qK0/zu0spVEKoeY2Q
	 0uQ2FcfBEiAiW/ImEJDqwDG0HuomjvzZVHpFpjU50sY2wayyShShd2g4MTh7eOa6o/A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XhG4orjH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055724;
	bh=7QcJ6tBuLoqHPswlbVhYm5kRSsDto3rtTMzCHGSw+do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iKzXd+ZY5qlgM9a3kZBfMqrL3NFjSlUEHm1/qulN3GTqh5LVJCVR2ru4FlmBuoE/Z
	 NUZ4Uvd72WLJZ3riCGcaV67O7pHbkuUYRWc3KS5blSSIShaU2dX53+uOwu8hDC9LFL
	 Kc6sDgBH0KvCAezURTPBqkCZsI3guYHr4X6F/THWGolZlTT5SLzde1A/dMyy5nnCXS
	 uLz6ZsoakhDG5B0BGg+q/XqX9ElWZb3U25TQWeZ7/owjDBHO7mXMZrKtVIG/9Ailot
	 6iCHVg8o9KfuK5E/KR4MddnVzkg/F371Bf/01zR6RwwGiM9dXMPXMuAJDmE889ZobD
	 kNeoVaX6LQRJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F01280E1C;
	Mon, 30 Nov 2026 16:22:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 357F132D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 09:34:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1B50C80C38
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 09:34:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tBz9KcRAc6ci for <intel-wired-lan@lists.osuosl.org>;
 Thu, 26 Nov 2026 09:34:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B7A980AA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=111.22.67.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=111.22.67.151;
 helo=cmccmta8.chinamobile.com; envelope-from=guohongyu@cmss.chinamobile.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=cmss.chinamobile.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com
 header.a=rsa-sha256 header.s=default header.b=XhG4orjH
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com
 [111.22.67.151])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9B7A980AA6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 09:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cmss.chinamobile.com; s=default; l=0;
 h=from:subject:message-id:to:cc:mime-version;
 bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
 b=XhG4orjHsMt5yBOugUXML3k553m4+/j6ZLIsYxfO8yhktU1pFnD2qhw8XWxjEmzyNPec/krvyZWWP
 Xn7hib3NROSUT8RE6+W3RIiR6gqdWdG0+PxfN8eRVyJb9TU4XgaX6ghWyvIn0eHbDzc9mOGgBTNKjV
 katKky6gOXnnfSkg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b07fcfb525-97e2b;
 Thu, 26 Nov 2026 17:33:47 +0800 (CST)
X-RM-TRANSID: 2ee26b07fcfb525-97e2b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from localhost.localdomain (unknown[223.112.32.189])
 by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b07fcf9819-670bc;
 Thu, 26 Nov 2026 17:33:47 +0800 (CST)
X-RM-TRANSID: 2ee16b07fcf9819-670bc
From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alan.brady@intel.com,
 stable@vger.kernel.org, 13057616121@163.com
Subject: [PATCH v2] idpf: fix vport_id used as array index in MAC filter async
 handler
Date: Thu, 26 Nov 2026 17:26:27 +0800
Message-ID: <20261126092627.255454-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261126020854.233971-1-guohongyu@cmss.chinamobile.com>
References: <20261126020854.233971-1-guohongyu@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

idpf_mac_filter_async_handler() looks up the vport with
idpf_vid_to_vport(), but then indexes adapter->vport_config[] with
the raw vport_id from the message instead of using the vport it
just found.  vport_id is a device-assigned 32-bit number and is
not limited to num_max_vports, so vport_config[vport_id] can read
past the end of the array.  Use vport->idx, the array index the
rest of the driver uses.

During driver removal the vports are freed before the mailbox
work is cancelled, so this handler can still run while a vport it
looks up is being freed.  Return early if IDPF_REMOVE_IN_PROG is
set.

The filter removal loop in the same handler also leaks: it does
list_del() without kfree(), and if the response lists the same MAC
more than once it deletes the same entry twice.  Free the filter
and break out of the inner loop once it is removed.

Fixes: 41252855df77 ("idpf: add async_handler for MAC filter messages")
Cc: stable@vger.kernel.org
Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 1caf52706973..ff43a3d34eac 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3779,6 +3779,10 @@ static void idpf_mac_filter_async_handler(void *ctx,
 	if (!status || status == -ETIMEDOUT)
 		return;
 
+	/* vports are freed during removal, before this work is cancelled */
+	if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return;
+
 	ma_list = buff->iov_base;
 	/* make sure at least struct is there */
 	if (buff->iov_len < sizeof(*ma_list))
@@ -3794,7 +3798,7 @@ static void idpf_mac_filter_async_handler(void *ctx,
 	if (!vport)
 		goto invalid_payload;
 
-	vport_config = adapter->vport_config[le32_to_cpu(ma_list->vport_id)];
+	vport_config = adapter->vport_config[vport->idx];
 	ma_list_head = &vport_config->user_config.mac_filter_list;
 
 	/* We can't do much to reconcile bad filters at this point, however we
@@ -3804,8 +3808,11 @@ static void idpf_mac_filter_async_handler(void *ctx,
 	spin_lock_bh(&vport_config->mac_filter_list_lock);
 	list_for_each_entry_safe(f, tmp, ma_list_head, list)
 		for (i = 0; i < num_entries; i++)
-			if (ether_addr_equal(mac_addr[i].addr, f->macaddr))
+			if (ether_addr_equal(mac_addr[i].addr, f->macaddr)) {
 				list_del(&f->list);
+				kfree(f);
+				break;
+			}
 	spin_unlock_bh(&vport_config->mac_filter_list_lock);
 	dev_err_ratelimited(&adapter->pdev->dev, "Received error %d on sending MAC filter request\n",
 			    status);
-- 
2.43.0



