Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090D3606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 14:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Kld0yF/b;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oyK8ornc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D390E82236;
	Wed, 16 Dec 2026 14:00:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 78FV7MV-VPiT; Wed, 16 Dec 2026 14:00:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A30628219B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429654;
	b=geQuXKRw/e04j9SElTGWJGDJHs2Yu9XXZytCCT25inzr3A1lBId/PfMT9mdWYNDKjEnv
	 t1GgwUChcMaznNp7xG0VO5I/DjV3ZAHzshMv8y4vYX/hlJJp+7EoIj9NxoaNd5osC5zSx
	 07dp3j2I6znylGxUUQLy3EMCddTO/HR/JQduDkIzV5d9N1sAWIQGAu1WohpuLIAAIi+UO
	 D8uhrxuUtwx1lfQY2UBrmRUOn2ryPFCptN092dNUc14d/sgIFDi3yoBFhgQDne5A69gXp
	 6heE3FnJZAJy2f4W4oiwAJ5Ogkq2CCXI6TYUhgG96wuORI5wx/eqkcajPov/F/BSyVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pV8ZYyz793siVnnCCEHQ55V/XYepq+KsD4N7ZLylW/Q=;
	b=Ngg/+Z7zIfAJLd7ielDgPqyksQYiuC7AibIoE17xDm42WseoP3IoOvFVEw9V9BLdEXyA
	 2MwKs+aQUbEsS1P3eXOD98JyvSG3Qumiy4G2l5sKbQ+vsXatqNNE4I2l4khXc1kI6zXsT
	 nCTFsOJDHeaUUAl9W+dCFhtHXo2eKeGq8GL1dJqdIAHhCuhqXW2XEwH1ynAAJYudE8Xit
	 p/TxyxQqNya+y6FBa+ZYEDhEBVF4ulMbWAiaZKKFzli6iTD32/Ghm2edY9k6XpkkGbALa
	 RWV4O5lJhew+LH9dhxgsjah4l6DFFReMuxLU+8wtWMvMIYmOojecINxRbseC/1kHplg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797429654;
	bh=pV8ZYyz793siVnnCCEHQ55V/XYepq+KsD4N7ZLylW/Q=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Kld0yF/bkukSO6DlUGOeeXf24jSUw/q1iE7fUn9Yfz7yhS2Mfqk/6pDAbuZeD2N0i
	 45AaJ1cb9zmNrkPiRh9oU8FG7q4VacnUIutUxuScUr9nR7nsG5KC5rwJ5SIpE7UGAS
	 duVSHtxWBZiBrkKncy32Qzbw4i5pPyAiex9TG6DN7Xtt9h0zBfQp6bW/NbKa+MzGTp
	 HGuRJyL4qDFGr/LNAsqb0qGUUGMBVtbA5Halgy5ptoqF0PKuFLYX5AbSFwqsTXibIx
	 +gauJ7eh4kzKIDvppX8r31OjuF+xs/UzpyHNTqjR7LfP3wdHCRzdZJISZo99GsiUdA
	 t8g0IcAxBYsGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A30628219B;
	Wed, 16 Dec 2026 14:00:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D92374AB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 14:00:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BF0B860AD3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 14:00:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5cJoMViPD2Bs for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 14:00:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FD5060AAD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::f3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::f3; helo=mta1.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=oyK8ornc
Received: from mta1.migadu.com (out-243.mta1.migadu.com
 [IPv6:2001:41d0:203:375::f3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0FD5060AAD
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 14:00:47 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=dWKLxaF8Wsdc8xSIGopx+Y6MppJGJjxM+/cBqi+RBGM=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797429644; v=1; x=1798034444;
 b=oyK8orncKRAmDrQs0s5WxHsMcTDazkUBKBRTarceV7d0QIiCe69TC0DORqviVOpAS7Tx8UcB
 ynMjX+SFxdkrwwByE9cCCeoSEi/+IVEliwfkhrVTUj+qe0ilhrAahIZjR67xGiR1FZSLO84lAWs
 Fs7+nOhNbLIzcmZtVxEuFUgs=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 33c6578ee9bbe740;
 Wed, 16 Dec 2026 14:00:44 +0000
X-Mizu-Trace-ID: 33c6578ee9bbe740
X-Migadu-Flow: FLOW_OUT
Message-ID: <8e0d7e81-de5d-4239-9e6c-68688ee85522@linux.dev>
Date: Wed, 16 Dec 2026 14:00:42 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
To: Jacob Keller <jacob.e.keller@intel.com>,
 Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
 <sashiko-outbox-269716@kernel.org>
 <2f5ef9fd-766c-47a5-a3d8-3004763e9366@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <2f5ef9fd-766c-47a5-a3d8-3004763e9366@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 21:38, Jacob Keller wrote:
> On 12/14/2026 4:37 PM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] ice: ice_ptp_init() frees kworker before
>>    ptp_clock_unregister()
>> --
>>
>> commit 3165b2f94e31b43920f67f00beff739474edee0b
>> Author: Jacob Keller <jacob.e.keller@intel.com>
>>
>> ice: add PF to PTP port list only after initializing
>>
>> This commit reorders ice_ptp_init() so that the PTP kworker and port
>> timestamp tracker are initialized before ice_ptp_setup_pf() adds the PF
>> to the shared PTP port list, and delays queuing the periodic work until
>> the state is ICE_PTP_READY.
>>
>>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>>> index 4ac30bb92a075..58872e25c2340 100644
>>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> [ ... ]
>>> @@ -3551,16 +3556,19 @@ void ice_ptp_init(struct ice_pf *pf)
>>>   
>>>   	ptp->state = ICE_PTP_READY;
>>>   
>>> -	err = ice_ptp_init_work(pf, ptp);
>>> -	if (err)
>>> -		goto err_exit;
>>> +	/* Start periodic work now that the state is READY */
>>> +	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
>>>   
>>>   	dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
>>>   	return;
>>>   
>>> -err_clean_pf:
>>> +err_release_tx_tracker:
>>> +	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
>>> +err_release_kworker:
>>> +	kthread_cancel_delayed_work_sync(&ptp->work);
>>> +	kthread_destroy_worker(ptp->kworker);
>>> +	ptp->kworker = NULL;
>>>   	mutex_destroy(&ptp->port.ps_lock);
>>> -	ice_ptp_cleanup_pf(pf);
>>>   err_exit:
>>>   	/* If we registered a PTP clock, release it */
>>>   	if (pf->ptp.clock) {
>>
>> [Severity: Medium]
>> Can err_release_kworker destroy ptp->kworker while a concurrent /dev/ptpN
>> callback is still using it?
>>
>> On the clock-owner PF, ice_ptp_init_owner() publishes /dev/ptpN before
>> ice_ptp_init_work() and ice_ptp_init_port() run.  If ice_ptp_init_port()
>> fails, err_release_kworker cancels ptp->work, destroys ptp->kworker, and
>> clears it to NULL before err_exit calls ptp_clock_unregister() to drain
>> active callbacks:
>>
> 
> We really should delay ptp_clock_register until everything is
> initialized. I'll see how hard that is to fixup.

Ok, as you are already thinking of how to rewrite this part, could you
please move periodic work into ptp_clock_info->do_aux_work. That should
simplify worker management and make infrastructure work easier as there
will be common name for the ptp worker process
