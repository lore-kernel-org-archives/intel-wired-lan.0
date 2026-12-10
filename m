Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1B1606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 08:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=F1s2sALn;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hty4qz/p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ABB4240B61;
	Thu, 10 Dec 2026 08:36:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G_HMZyELVwtu; Thu, 10 Dec 2026 08:36:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 16B2440B64
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796891788;
	b=dse1ONuI3FpVuAZGe/rlh1cFAQ9l/WitcvcOnnyOqo6vTMHyPbUmAAhcsAKZOCsDFnfy
	 Z0V/Yt3wBd2D4il9SdWTJs2B0czq2eWscI5UtmJUVrMabkzLjvXE/UXjrps5KU5qtMLFs
	 wW8hyqc5W8eEpR0Y2oX7uROlS+qKqfooZsTKRimLHISVnTIQrysO5jN8fOrT4gghTIVbV
	 DqorGbnK3Ue5fQVHxaIOsLMFdO8b45l8yEsFElBJDN1IxO0u+ogXDZBbxaShLew45uxzq
	 Vj5GvoTm8zOvZnlUm5/MhRla0DxxlDrH01QYSv4b2Cj5EKdboqZSSr6IsBoZXuhdzZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796891788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
	b=h+1kB3YH5OBSOac3Gzzm5NdV6a7/X8TFbxMZmPLn4luJnXuQl3PTn9KZZps7h6EJcdG6
	 9wdZuEskNl9nYG1FhSrpLDltjq0FmTOp6HzyU2OOwJ151FBaQQC0SCI7pt1KatnILdcxm
	 eJ7eckO7pwPnxS2SGUf/Wx5cBM1FDw9PiTvbT+B6IdDhySVLVoNasGQlXJiDXWv4dhfS3
	 FCcETj708UMpF2dRqSZk8Yy4J2/bzamdPhLtnChnAl8twEcI/loxV0PJT6zRhkR11yJhn
	 HYWZHexHn/NqV3rPsiaLwzV7zMLF15uZHkJ2/YT+6pyh189j2eU7Ld9OIBcf9PZRBeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796891788;
	bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F1s2sALnLRVwNnJn1pajhXQIVsrx1mBgUkOkChe1/UtOUu+W9eNiqBWkwDvz4YXaN
	 UAYePi76p9TARM9LaZsQcNc9ZYkz+XGKY+gYTJyakCcY5/lC1MaS8v2yFd8UOmqqCY
	 UtcPaB2aKi3VDEU5/LAbtkyCI5VuFMgI2c4ocPuKgPDuD/xWgstE9UpJeJexlvWMYE
	 kHEjGcQ/7DJYmZstkyxX1UhCrENrv4ZykYilZaCT6aV4gII/ZUhq43so9DN8TemtZ4
	 2nJ6E6oTYNuImbhKj3c6dwR/PI6q0dHiWLy6Y775+Bej7Lts2LWYjW3C994euP2ZIc
	 HNjlS+hxKhcOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16B2440B64;
	Thu, 10 Dec 2026 08:36:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A9EC3426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:36:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 91AA460616
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:36:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id svQ_fNi2vdmb for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 08:36:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1A0B6607BE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=pabeni@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=hty4qz/p
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1A0B6607BE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796891783;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
 b=hty4qz/peaM4sdpgzZc1M8FGw/ifI3YdmYv+GVSLYnqpz1LkevMSpx6rJIN1bmcR7BEqwL
 PvCZ3/R+g+GyB1GVi6aF5wYnoNHM9RcN4ZnBlLWZ30QHvnFwNNdrS19HwtAzkRO0HFDPSk
 DY+EBUso9SM53sl88qLDgRyHlkkhEtk=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-437-4bLW7WlvO7uXQqV6ury89A-1; Thu, 10 Dec 2026 08:36:18 +0000
X-MC-Unique: 4bLW7WlvO7uXQqV6ury89A-1
X-Mimecast-MFC-AGG-ID: 4bLW7WlvO7uXQqV6ury89A_1796891777
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4b9f361d9b8so1241513f8f.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 00:36:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796891777; x=1797496577;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
 b=o0LMXlD6BCwhmkS4Pn0Kyis29cylPis4WDe+HPuOtG2v24VgZWEVJ0yizVjf4PV/zO
 dwhd74o4gsvf5slCm0WncOm8slwSNtiAK5r1d2WnUGa/NB1AxxJm/3Ze6m2kfuKraeiP
 25MHCO77gMmUUcoNd9dA64VgqfyP9x8Qc/KH9S72qFq7Pw4Cfh1hkxdBhCdyQlqyHHOW
 AOdKjGVcZgGicPj7Ahv5Ks+SfdIc2Oz8DSrYSJ5KN2sCEOHf/VuHFOKvofKP+1elt6Ln
 36CQ4B0POikY1LDu4D44+RKBptUIlsJO6ZSMpWv95Fb8lWIQQxPkWhks7lZ7qGdsWiDZ
 oeqw==
X-Gm-Message-State: AB4q+uE9L3MaJGDmU8KRyeB+wff+s6pqNj6G6SGdoK2cgrsXExaWTtp0
 M9Q7HRE/wYvFA4nrvl4gdAvdey6Sligkyf9L8kLNel0hokvc7zPJ0zLrLlaTFTTjyxlWLJWizaO
 eWWxZVbywBgb308Kzcf2T+ctGfXHZSIi7oFHm5bJzGEFfiKVzRZ8O1PPuKUyPC2LxXfjo1XY=
X-Gm-Gg: AZFdTZcyxI664+VMkq/tI3kEpwsRH1vdEe23MA1dWL4fAqOCBTHkx2Q5j/5aX+3e6Sm
 Vdi+k+EHqyNIyqIsDNz/gIB7MwB71ERaglD5VFdgO/UOUnVsaEgowGVvyEZ1dN0jDtdEQ6nZGBa
 sH82GMFamIok+Z1/1+9iycdzBYeVtLzqUBe6k0zV+1FtNYXijOV2MHize46uzRo1SrhpWgagsak
 C1+nBK0lLqOjvfAHVmSLbF1wUexuLv71a89Y32GsocojmaNndErbsfFEDfFr01U6GDTCa79nMVz
 Tq7fU9UhZZ2fdHt2CRH6Ugsl6MF/MeqzZjHRyO8y6tvr9iRNgEa4+5xeeoZeSILAIzke8O3sYEw
 IcshQwPtGKm4IRtvIgmhY3x7OXRlJkFjoBdsnIABdsVhkcF7hez4bLKHFX8q3wOufn2jYEZl6a1
 +UkL8R7XE58MC3mVhOj6GaSKHBz4Xb3Uch6a2jvaFYkb9A
X-Received: by 2002:a05:6000:420c:b0:494:6f49:246d with SMTP id
 ffacd0b85a97d-4e04c0205c6mr8715964f8f.24.1796891777128; 
 Thu, 10 Dec 2026 00:36:17 -0800 (PST)
X-Received: by 2002:a05:6000:420c:b0:494:6f49:246d with SMTP id
 ffacd0b85a97d-4e04c0205c6mr8715915f8f.24.1796891776594; 
 Thu, 10 Dec 2026 00:36:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it.
 [82.192.128.231]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298aa4cfsm11661766f8f.44.2026.12.10.00.36.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:36:15 -0800 (PST)
Message-ID: <147621eb-ac7b-4e70-9063-5858b6df3516@redhat.com>
Date: Thu, 10 Dec 2026 09:36:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5] ice: fix Tx hang dump using stale tx_buf[0].skb
To: Vincent Choiniere <choiniere.vincent@hydroquebec.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Matt Fleming <mfleming@cloudflare.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, stable@vger.kernel.org
References: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jTdpBeDG_SkBen7IwiKXktEZibIzJD9Fk_dJPmb-rNI_1796891777
X-Mimecast-Originator: redhat.com
Content-Language: en-US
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 22:54, Vincent Choiniere wrote:
> ice_tx_hang_reporter_dump() always reads tx_ring->tx_buf[0].skb,
> regardless of next_to_clean. The Tx cleanup path frees the skb and
> marks the buffer empty without clearing the skb pointer, so slot 0 can
> hold a stale pointer. A NULL check alone does not cover this, and
> devlink_fmsg_dump_skb() can fault on the freed skb.
> 
> Using tx_buf[next_to_clean] alone does not fix the lifetime issues.
> The dump runs from the service task without synchronization with Tx
> cleanup or ring replacement:
> 
> - ice_clean_tx_irq() can free the skb at next_to_clean while the
>    report is being prepared. It calls napi_consume_skb() before
>    marking the buffer empty.
> - The ring saved by ice_tx_timeout() can be replaced or freed before
>    the service task runs. ethtool -G replaces the ring contents and
>    frees tx_buf and desc, while ethtool -L can free whole rings.
> 
> Record the queue index, next_to_clean and next_to_use at timeout time.
> Before reporting, take RTNL and check that the timeout was on the PF
> VSI, that the VSI is up and that the timed-out queue still maps to the
> saved ring. A freed ring can be reused for another queue, so a pointer
> match alone is not enough. Copy the descriptors and IRQ name while the
> ring storage is protected against replacement. If the check fails or
> the copy cannot be made, report only the values recorded at timeout
> time.
> 
> As before this patch, a successful snapshot shows the ring when the
> report is generated. A reset of the same queue after the timeout, for
> example by ethtool -G or an MTU change, is not detected.
> 
> Tx cleanup can still run while the ring state is copied, so do not
> dereference the skb. Retain only its pointer value in the dump and
> remove the skb contents.
> 
> Release RTNL before calling devlink_health_report(), which takes the
> devlink instance lock. Build the dump from the copied data and free
> the descriptor copy after reporting.
> 
> This leaves devlink_fmsg_dump_skb() without users; its removal is left
> to a net-next follow-up.
> 
> Observed on an E810 PF passed through to a KVM guest with Ubuntu
> kernel 7.0.0-14 (PREEMPT_RT and a local scheduler patch): a delayed
> queue IRQ led to a Tx timeout and a page fault in
> devlink_fmsg_dump_skb():

Do I read correctly that you need OoT kernel changes to actually
trigger the bug? If so this is net-next material without the stable
tag.

/P

