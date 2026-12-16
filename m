Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A730606A320
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 11:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IgN/44iv;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V9Ik4KKl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A51F82101;
	Wed, 16 Dec 2026 11:21:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u7fh4B9aRyX8; Wed, 16 Dec 2026 11:21:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5C8CD82109
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420078;
	b=kmB4okbxxK4DyB9nCuA+dX6wugce5WN64M/GNMkOY9Cbit3//xTGxfKRCPlUAgrjad80
	 IrdgPxGCPoTDppu3SHpkIw7Zl6I9BYDmUZoAtbFhDHVOyUs8McfaMxGDjJRm4zeEItZ6m
	 VtkaK87SVrxnaPqLdUbcvQmVfUqQrKjCAOzOASpzkaj52pXYO8w0/QnUxkh6EbPuKq7ri
	 2UR5o2yuABjTo/FNupucQIN5Ca7iIbOvCxYbRvxOFUOKpj/+iaID8EmwCXhcxuttNAyL/
	 sG6JfZaoR7QnmmL56kZWvxMDf2IKtdO/150nX2DuzOwda8TJxszPKaD7QU6oFfFnVng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bxrjebzGlZxpS8p2igaf4BPx2blHCHzfXBdOOzMKjFg=;
	b=fmCBM/UUt/0zbN85etnJeL6N0E0ACSmdirZZRGFfonfIhWHPAe+Vf1eLGK3mmXUE6Ooc
	 RJOXKsIhIkDLjzUnQfOxtoR0pTykB1jAY9GKM5usJxGDZXi4AwwruMSoHd+cctMrQZnV8
	 KvAP+D+EL1Ik7/3KLLZIt5AHRNaU1DCjNINNUV3FyxRDAEKaZsvDxrEl8pV3ZBFPznX9J
	 CSuZ4DOslTLxjmRK858Cz5echlkVCMwzgY6Vc1Q6eDkuK2ewJFk3zFH0GD6Cw+wgRq5aj
	 bvy1vtVhgrFLV7ob4c9mMrDrt2+U92XgZ9og2tT3ERoqHCjwhFjf36i4zlKHTITYI/g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V9Ik4KKl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797420078;
	bh=bxrjebzGlZxpS8p2igaf4BPx2blHCHzfXBdOOzMKjFg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IgN/44ivVHM2gyafauytQWwrtklMH/DnAJoLH0qeWdLfaNXnjjq1qvFHaOm9zD3dB
	 F+/ys0pR0W5bycAmJ2h6xhGsTSo+8jF28sflZ2xza+qXKnVSgbNS7Ah0F0gAeGq9dS
	 r6vyXanzDMwG1G/+RdTKoQez4h2W8t0j+BAMNRFa7BrOsrHeb6I56SDC4ps65wmEDm
	 b/YYVgX9aZU8iAtA9wZdEtvywFldENbpGuU4oew0GJOee6HLTcStLrHCopNxWJJHQp
	 24QUgLtxngzxrfIAHgulbp1F/wEuR4H01m/Bc3gZ5xcCA/X8+cRnJGlO71XXOZfyWX
	 gcmASvw+60mxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C8CD82109;
	Wed, 16 Dec 2026 11:21:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 55AEEF3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 11:21:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4752482109
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 11:21:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T3D6hxoKEYjd for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 11:21:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B9C8482101
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::206"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::206; helo=mout-b-206.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=V9Ik4KKl
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org
 [IPv6:2001:67c:2050:102:465::206])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B9C8482101
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 11:21:15 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jqBLZ4BjCzH6;
 Wed, 16 Dec 2026 12:21:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797420070;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bxrjebzGlZxpS8p2igaf4BPx2blHCHzfXBdOOzMKjFg=;
 b=V9Ik4KKlrpM0PFeJCNAvRyDXN7c4KNasT8dQ1X9CHqgVA49ogqnZj5h56OtMI6cs2jCvL9
 f25BZw5Dy672aP1oZTzV5W2YsaHZKG0kcPJfH2vxBGdtvy5K/f/26ti6eUR/uufYLwr5Gb
 C06+Ggh4y1LaXWRVbeta9KFvIh/7ifqR2/exifDZLs2DU0xcMRmdgludM1vijl8bbFvOP5
 sSyP9VkpqswCF+Rs1WN49fSLBD4eHEbeeV82oU1rr133zOtZl1AFE2WcTL0J6d1nfY5NnN
 0AIUVX4N/4ZQV+dBovtzxJR7BpoX4xY53K9wLqYWBqCGnwPElM0mRC2jPwFwkQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
Message-ID: <2dcc0168-eb2c-4815-b826-659a8ab81064@mandelbit.com>
Date: Wed, 16 Dec 2026 12:21:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v9 1/6] igb: don't wait for RTNL when runtime
 suspending
To: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Cc: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 "Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Joe Damato <joe@dama.to>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Sven Auhagen <sven.auhagen@voleatech.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-2-antonio@mandelbit.com>
 <PH0PR11MB590273FE4A427DFF43378C63F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <PH0PR11MB590273FE4A427DFF43378C63F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jqBLZ4BjCzH6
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 16/12/2026 12:07, Jagielski, Jedrzej wrote:
> From: Antonio Quartulli <antonio@mandelbit.com>
> Sent: Wednesday, December 16, 2026 11:24 AM
> 
>> The PM core marks the device as suspending before calling
>> igb_runtime_suspend(), which takes RTNL. An RTNL holder that resumes the
>> device meanwhile, e.g. ethtool, igb_open() or igb_close(), waits for the
>> suspend to end, and the suspend waits for RTNL: both hang, with RTNL
>> taken.
>>
>> The suspend still needs RTNL, as it closes the interface and frees the
>> queues. When runtime suspending, only try to take it, and return -EBUSY
>> if it's taken, which keeps the device active. Retry from a work item:
>> once the failed suspend is over, an idle check schedules a new suspend
>> if the link is still down.
>>
>> Fixes: 9474933caf21 ("igb: close/suspend race in netif_device_detach")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
>> ---
>> v9: the retry work waits for the failed suspend and asks for an idle
>> check, instead of resuming the device, which could wake a device
>> suspended meanwhile (Sashiko)
>> v8: move the new work item to the bottom of struct igb_adapter (Sashiko)
>> v7: no changes
>> v6: new patch (Sashiko)
>>
>> drivers/net/ethernet/intel/igb/igb.h      |  2 ++
>> drivers/net/ethernet/intel/igb/igb_main.c | 28 ++++++++++++++++++++++-
>> 2 files changed, 29 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
>> index 8c9b020..55c542f 100644
>> --- a/drivers/net/ethernet/intel/igb/igb.h
>> +++ b/drivers/net/ethernet/intel/igb/igb.h
>> @@ -676,6 +676,8 @@ struct igb_adapter {
>> 	struct vf_mac_filter *vf_mac_list;
>> 	/* lock for VF resources */
>> 	spinlock_t vfs_lock;
>> +
>> +	struct work_struct rpm_retry_task;
>> };
>>
>> /* flags controlling PTP/1588 function */
>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>> index d4a897a..40affe4 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>> @@ -119,6 +119,7 @@ static void igb_set_rx_mode(struct net_device *);
>> static void igb_update_phy_info(struct timer_list *);
>> static void igb_watchdog(struct timer_list *);
>> static void igb_watchdog_task(struct work_struct *);
>> +static void igb_rpm_retry_task(struct work_struct *);
>> static netdev_tx_t igb_xmit_frame(struct sk_buff *skb, struct net_device *);
>> static void igb_get_stats64(struct net_device *dev,
>> 			    struct rtnl_link_stats64 *stats);
>> @@ -3426,6 +3427,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>>
>> 	INIT_WORK(&adapter->reset_task, igb_reset_task);
>> 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
>> +	INIT_WORK(&adapter->rpm_retry_task, igb_rpm_retry_task);
> 
> Looks like some kind of w/a, not a proper fix. We are covering the
> deadlock, not eliminating the cause of it. Probably would be better
> to have proper refactor of runtime_suspend implementation.
> 
> Adding dedicated workque for each possible deadlock case is not
> a direction we want to go i believe

I agree it can be overkill indeed.
I was still trying to keep the footprint low for a fix, but I am with 
you that this would require a proper larger refactoring..

> 
> Whats the motivation behind this patch? It was added to the series
> because Sashiko fired with a warning for this as a preexisting one.

Correct. Sashiko flagged it as preexisting (I think it's there since the 
10 yo commit 9474933caf21), but since patch 2/6 is adding yet another 
RTNL holder, I thought it would make sense to attempt fixing it, before 
risking to make it worse.

Also, I could reproduce this with ethtool running during a runtime 
suspend event, therefore it's not so theoretical (although we have lived 
with it for 10y).

What do you suggest? Should we drop this patch from the series and 
attempt fixing this specific issue separately later on in net-next with 
a proper refactoring?

Alternatively, I could rework patch 1 to make igb_runtime_suspend() 
return -EBUSY when RTNL is taken and let the core auto-reschedule 
another attempt.
We'd not be fixing the core issue yet, but at least the workaround is 
less invasive and we'd avoid the deadlock.

[and thanks for the review! ;)]

Regards,

> 
>>
>> 	/* Initialize link properties that are user-changeable */
>> 	adapter->fc_autoneg = true;
>> @@ -3889,6 +3891,7 @@ static void igb_remove(struct pci_dev *pdev)
>>
>> 	cancel_work_sync(&adapter->reset_task);
>> 	cancel_work_sync(&adapter->watchdog_task);
>> +	cancel_work_sync(&adapter->rpm_retry_task);
>>
>> #ifdef CONFIG_IGB_DCA
>> 	if (adapter->flags & IGB_FLAG_DCA_ENABLED) {
>> @@ -9501,7 +9504,18 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
>> 	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
>> 	bool wake;
>>
>> -	rtnl_lock();
>> +	/* The PM core marks the device as suspending before a runtime
>> +	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
>> +	 * waits for the suspend to end: waiting for RTNL here would deadlock.
>> +	 * Only try to take it: -EBUSY keeps the device active, and
>> +	 * igb_rpm_retry_task() retries through igb_runtime_idle().
>> +	 */
>> +	if (!runtime) {
>> +		rtnl_lock();
>> +	} else if (!rtnl_trylock()) {
>> +		schedule_work(&adapter->rpm_retry_task);
>> +		return -EBUSY;
>> +	}
>> 	netif_device_detach(netdev);
>>
>> 	if (netif_running(netdev))
>> @@ -9666,6 +9680,18 @@ static int igb_runtime_idle(struct device *dev)
>> 	return -EBUSY;
>> }
>>
>> +/* Once the failed suspend is over, igb_runtime_idle() schedules a new one if
>> + * the link is still down. A device suspended meanwhile is left alone.
>> + */
>> +static void igb_rpm_retry_task(struct work_struct *work)
>> +{
>> +	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
>> +						   rpm_retry_task);
>> +
>> +	pm_runtime_barrier(&adapter->pdev->dev);
>> +	pm_request_idle(&adapter->pdev->dev);
>> +}
>> +
>> static int igb_runtime_suspend(struct device *dev)
>> {
>> 	return __igb_shutdown(to_pci_dev(dev), NULL, 1);
>> -- 
>> 2.56.1
> 

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

